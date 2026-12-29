import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class MealAnalysisResult {
  final String foodName;
  final String servingSize;
  final int calories;
  final double proteinG;
  final double carbsG;
  final double fatG;
  final double fiberG;
  final double sugarG;
  final String healthNote;
  final String confidence;

  const MealAnalysisResult({
    required this.foodName,
    required this.servingSize,
    required this.calories,
    required this.proteinG,
    required this.carbsG,
    required this.fatG,
    required this.fiberG,
    required this.sugarG,
    this.healthNote = '',
    this.confidence = 'Estimated',
  });

  factory MealAnalysisResult.fromJson(Map<String, dynamic> json) {
    return MealAnalysisResult(
      foodName: (json['foodName'] as String?)?.trim().isNotEmpty == true
          ? (json['foodName'] as String).trim()
          : 'Meal',
      servingSize: (json['servingSize'] as String?) ?? '1 serving',
      calories: (json['calories'] as num?)?.round() ?? 0,
      proteinG: (json['proteinG'] as num?)?.toDouble() ?? 0,
      carbsG: (json['carbsG'] as num?)?.toDouble() ?? 0,
      fatG: (json['fatG'] as num?)?.toDouble() ?? 0,
      fiberG: (json['fiberG'] as num?)?.toDouble() ?? 0,
      sugarG: (json['sugarG'] as num?)?.toDouble() ?? 0,
      healthNote: (json['healthNote'] as String?) ?? '',
      confidence: (json['confidence'] as String?) ?? 'AI Estimate',
    );
  }
}

class AiServiceException implements Exception {
  final String message;
  const AiServiceException(this.message);

  @override
  String toString() => message;
}

class AiService {
  AiService._();

  static final AiService instance = AiService._();

  static const String _compileTimeKey = String.fromEnvironment('GEMINI_API_KEY');
  static const String _prefsKey = 'gemini_api_key_override';
  static const String _model = 'gemini-3.5-flash-lite';

  Future<String> getApiKey() async {
    if (_compileTimeKey.trim().isNotEmpty) {
      return _compileTimeKey.trim();
    }
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getString(_prefsKey) ?? '').trim();
  }

  Future<void> setRuntimeApiKey(String key) async {
    final prefs = await SharedPreferences.getInstance();
    if (key.trim().isEmpty) {
      await prefs.remove(_prefsKey);
    } else {
      await prefs.setString(_prefsKey, key.trim());
    }
  }

  Future<bool> hasApiKey() async => (await getApiKey()).isNotEmpty;

  Future<String> _callGemini(List<Map<String, dynamic>> parts) async {
    final apiKey = await getApiKey();
    if (apiKey.isEmpty) {
      throw const AiServiceException(
        'Gemini API key not configured. Add your key in Settings -> AI Assistant, '
        'or build with --dart-define=GEMINI_API_KEY=YOUR_KEY.',
      );
    }

    final uri = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/$_model:generateContent?key=$apiKey',
    );

    final response = await http
        .post(
          uri,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'contents': [
              {'parts': parts},
            ],
            'generationConfig': {
              'temperature': 0.3,
              'maxOutputTokens': 700,
            },
          }),
        )
        .timeout(const Duration(seconds: 30));

    if (response.statusCode != 200) {
      String message = 'AI request failed (${response.statusCode}).';
      try {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;
        final err = decoded['error'] as Map<String, dynamic>?;
        if (err?['message'] != null) {
          message = err!['message'].toString();
        }
      } catch (_) {}
      throw AiServiceException(message);
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final candidates = data['candidates'] as List<dynamic>?;
    if (candidates == null || candidates.isEmpty) {
      throw const AiServiceException('AI returned no response.');
    }
    final content = candidates.first['content'] as Map<String, dynamic>?;
    final respParts = content?['parts'] as List<dynamic>?;
    if (respParts == null || respParts.isEmpty) {
      throw const AiServiceException('AI returned an empty message.');
    }
    return (respParts.first['text'] as String?) ?? '';
  }

  Map<String, dynamic> _extractJsonObject(String raw) {
    final cleaned = raw
        .replaceAll(RegExp(r'```json', caseSensitive: false), '')
        .replaceAll('```', '')
        .trim();
    final start = cleaned.indexOf('{');
    final end = cleaned.lastIndexOf('}');
    if (start == -1 || end == -1 || end <= start) {
      throw const AiServiceException('Could not parse AI nutrition response.');
    }
    return jsonDecode(cleaned.substring(start, end + 1)) as Map<String, dynamic>;
  }

  /// Analyzes a meal photo using Gemini Vision and returns structured macros.
  Future<MealAnalysisResult> analyzeMealPhoto(String photoPath) async {
    final file = File(photoPath);
    if (!await file.exists()) {
      throw const AiServiceException('Captured photo file was not found.');
    }

    final bytes = await file.readAsBytes();
    final base64Image = base64Encode(bytes);
    final ext = photoPath.toLowerCase();
    final mimeType = ext.endsWith('.png') ? 'image/png' : 'image/jpeg';

    const prompt = '''
Identify the meal in this image and estimate its nutrition realistically for a single visible serving.
Return ONLY valid JSON with these exact keys (numbers must be JSON numbers, not strings):
{
  "foodName": "short descriptive meal name",
  "servingSize": "e.g. 1 plate / 1 bowl / 2 pieces",
  "calories": 450,
  "proteinG": 25,
  "carbsG": 45,
  "fatG": 16,
  "fiberG": 5,
  "sugarG": 6,
  "confidence": "High | Medium | Low",
  "healthNote": "one brief friendly nutrition tip (max 15 words)"
}
If no food is visible, set foodName to "No food detected" and all numbers to 0.
''';

    final text = await _callGemini([
      {'text': prompt},
      {
        'inline_data': {
          'mime_type': mimeType,
          'data': base64Image,
        },
      },
    ]);

    return MealAnalysisResult.fromJson(_extractJsonObject(text));
  }

  /// Estimates calories & macros from a meal description (e.g., "2 eggs and toast").
  Future<MealAnalysisResult> estimateNutritionFromText(
    String mealDescription,
  ) async {
    final query = mealDescription.trim();
    if (query.isEmpty) {
      throw const AiServiceException('Please describe your meal first.');
    }

    final prompt = '''
Estimate realistic nutrition facts for this meal: "$query".
Return ONLY valid JSON with these exact keys (numbers must be JSON numbers, not strings):
{
  "foodName": "clean meal title",
  "servingSize": "e.g. 1 bowl / 2 pieces",
  "calories": 350,
  "proteinG": 18,
  "carbsG": 40,
  "fatG": 12,
  "fiberG": 4,
  "sugarG": 5,
  "confidence": "AI Estimate",
  "healthNote": "one brief friendly nutrition tip (max 15 words)"
}
''';

    final text = await _callGemini([
      {'text': prompt},
    ]);

    return MealAnalysisResult.fromJson(_extractJsonObject(text));
  }

  /// Generates a concise personalized weekly health summary from Firestore data.
  Future<String> generateWeeklySummary(Map<String, dynamic> summary) async {
    final prompt = '''
You are a friendly, encouraging wellness coach (not a doctor).
Based on this user's last 7 days of Health Tracker data:
${jsonEncode(summary)}

Write a warm, practical weekly summary in 3 short sentences:
1. Highlight one positive habit or metric.
2. Point out one realistic area to improve.
3. Suggest one simple step for tomorrow.
Do not use markdown bullet symbols or medical diagnoses.
''';

    final text = await _callGemini([
      {'text': prompt},
    ]);
    return text.trim();
  }

  /// Generates non-diagnostic wellness note for a logged symptom.
  Future<String> generateSymptomWellnessNote({
    required String symptom,
    required int severity,
    required String duration,
    required String notes,
  }) async {
    final prompt = '''
You are a gentle wellness assistant (NOT a doctor). The user logged a symptom:
- Symptom: $symptom
- Severity: $severity / 5
- Duration: $duration
- Notes: $notes

Give 2 short sentences of safe, general self-care guidance (e.g., rest, hydration, tracking triggers) and end with a short reminder to consult a healthcare professional if symptoms persist or worsen.
''';

    final text = await _callGemini([
      {'text': prompt},
    ]);
    return text.trim();
  }
}
