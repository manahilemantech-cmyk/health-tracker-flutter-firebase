# Health Tracker — Flutter, Firebase & Gemini AI

A full-featured cross-platform Health Tracker app built with **Flutter**, **Firebase Authentication**, **Cloud Firestore**, and **Gemini AI**.

## Team Contributors

| Contributor | GitHub | Module / Responsibilities |
| :--- | :--- | :--- |
| **Huzaira Rehman** | [@Huzaira-Rehman](https://github.com/Huzaira-Rehman) | Project setup, configs, assets, core navigation, auth, onboarding, dashboard & analytics (20 screens) |
| **Maryam Zahid** | [@MaryamZahid-SE](https://github.com/MaryamZahid-SE) | Vitals, medicine tracking, BMI/weight, mood, symptoms, emergency card, connected devices & progress reports (20 screens) |
| **Manahil Eman** | [@manahilemantech-cmyk](https://github.com/manahilemantech-cmyk) | Fitness, workouts, steps, hydration, sleep, nutrition/food diary & scanner (21 screens) + Firebase backend, Firestore CRUD & Gemini AI |

## Key Features
- **Firebase Auth:** Email/Password signup, login, email verification, password reset & session persistence
- **Cloud Firestore CRUD:** Real-time synced collections under `users/{uid}` (`steps_logs`, `water_logs`, `meals`, `sleep_logs`, `workouts`, `weight_logs`, `vitals_*`, `medicines`, `mood_logs`, `symptom_logs`, `emergency_card`, `ai_insights`)
- **Gemini AI Integration:**
  - Meal photo nutrition scanner (`food_photo_scanner_screen.dart` -> `food_analysis_result_screen.dart`)
  - Text-based AI nutrition auto-fill (`add_food_manually_screen.dart`)
  - Weekly health insight generator (`weekly_health_report_screen.dart`)
  - Optional wellness notes on symptom logs (`symptom_tracker_screen.dart`)
- **Security Rules & Indexes:** Deployed via `firestore.rules` and `firestore.indexes.json` (`request.auth.uid == userId` scoping)

## Running Locally
```bash
flutter pub get
flutter run
```
To enable Gemini AI features, enter your key in **Profile → Settings → AI Assistant (Gemini API Key)** or run with:
```bash
flutter run --dart-define=GEMINI_API_KEY=YOUR_KEY
```

**Firebase Project ID:** `health-tracker-flutter-48291`
