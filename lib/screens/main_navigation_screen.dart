
import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../services/health_data_sync.dart';
import '../widgets/health_bottom_nav.dart';
import 'login_screen.dart';

import 'home_dashboard_screen.dart';
import 'track_hub_screen.dart';
import 'quick_add_screen.dart';
import 'profile_screen.dart';
import 'goals_screen.dart';
import 'streaks_achievements_screen.dart';
import 'health_calendar_screen.dart';
import 'settings_screen.dart';
import 'notifications_screen.dart';
import 'connected_devices_screen.dart';
import 'emergency_health_card_screen.dart';

import 'step_tracker_screen.dart';
import 'walking_analytics_screen.dart';

import 'calorie_dashboard_screen.dart';
import 'calorie_analytics_screen.dart';
import 'food_diary_screen.dart';
import 'add_food_manually_screen.dart';
import 'food_photo_scanner_screen.dart';
import 'food_analysis_result_screen.dart';
import 'nutrition_analytics_screen.dart';

import 'hydration_tracker_screen.dart';
import 'hydration_history_screen.dart';

import 'sleep_dashboard_screen.dart';
import 'sleep_analytics_screen.dart';

import 'workout_dashboard_screen.dart';
import 'workout_library_screen.dart';
import 'full_body_strength_detail_screen.dart';
import 'outdoor_walking_detail_screen.dart';
import 'morning_mobility_detail_screen.dart';
import 'active_workout_screen.dart';
import 'workout_history_screen.dart';

import 'weight_tracker_screen.dart';
import 'bmi_tracker_screen.dart';

import 'vitals_dashboard_screen.dart';
import 'heart_rate_tracker_screen.dart';
import 'blood_pressure_screen.dart';
import 'blood_glucose_screen.dart';
import 'glucose_analytics_screen.dart';

import 'blood_oxygen_screen.dart';
import 'body_temperature_screen.dart';
import 'oxygen_analytics_screen.dart';
import 'temperature_analytics_screen.dart';

import 'medicine_dashboard_screen.dart';
import 'add_medicine_screen.dart';
import 'mood_tracker_screen.dart';
import 'symptom_tracker_screen.dart';

import 'health_analytics_screen.dart';
import 'weekly_health_report_screen.dart';
import 'monthly_progress_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  final int initialTab;

  const MainNavigationScreen({
    super.key,
    this.initialTab = 0,
  });

  @override
  State<MainNavigationScreen> createState() =>
      _MainNavigationScreenState();
}

class _MainNavigationScreenState
    extends State<MainNavigationScreen> {
  static const Color orange = Color(0xFFFF663B);
  static const Color background = Color(0xFFF6F7F9);

  late int _selectedIndex;

  final List<Widget> _pageStack = [];

  @override
  void initState() {
    super.initState();

    _selectedIndex = widget.initialTab == 2
        ? 0
        : widget.initialTab.clamp(0, 4).toInt();
    HealthDataSync.instance.startListening();
  }

  void _selectTab(int index) {
    if (index == 2) {
      _openQuickAdd();
      return;
    }

    setState(() {
      _selectedIndex = index.clamp(0, 4).toInt();
      _pageStack.clear();
    });
  }

  void _openPage(Widget page) {
    setState(() {
      _pageStack.add(page);
    });
  }

  void _closePage() {
    if (_pageStack.isNotEmpty) {
      setState(() {
        _pageStack.removeLast();
      });
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: orange,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _openWalkingAnalytics() {
    _openPage(
      WalkingAnalyticsScreen(
        onBack: _closePage,
      ),
    );
  }

  void _openSteps() {
    _openPage(
      StepTrackerScreen(
        onBack: _closePage,
        onOpenAnalytics: _openWalkingAnalytics,
      ),
    );
  }

  void _openCalorieAnalytics() {
    _openPage(
      CalorieAnalyticsScreen(
        onBack: _closePage,
      ),
    );
  }

  void _openAddFoodManually() {
    _openPage(
      AddFoodManuallyScreen(
        onBack: _closePage,
      ),
    );
  }

  void _openNutritionAnalytics() {
    _openPage(
      NutritionAnalyticsScreen(
        onBack: _closePage,
      ),
    );
  }

  void _openHydrationHistory() {
    _openPage(
      HydrationHistoryScreen(
        onBack: _closePage,
      ),
    );
  }

  void _openHydrationTracker() {
    _openPage(
      HydrationTrackerScreen(
        onBack: _closePage,
        onOpenHistory: _openHydrationHistory,
      ),
    );
  }

  void _openSleepAnalytics() {
    _openPage(
      SleepAnalyticsScreen(
        onBack: _closePage,
      ),
    );
  }

  void _openSleepDashboard() {
    _openPage(
      SleepDashboardScreen(
        onBack: _closePage,
        onOpenAnalytics: _openSleepAnalytics,
      ),
    );
  }

  void _openWeightTracker() {
    _openPage(
      WeightTrackerScreen(
        onBack: _closePage,
      ),
    );
  }

  void _openBmiTracker() {
    _openPage(
      BmiTrackerScreen(
        onBack: _closePage,
      ),
    );
  }

  void _openHeartRate() {
    _openPage(
      HeartRateTrackerScreen(
        onBack: _closePage,
      ),
    );
  }

  void _openBloodPressure() {
    _openPage(
      BloodPressureScreen(
        onBack: _closePage,
      ),
    );
  }

  void _openGlucoseAnalytics() {
    _openPage(
      GlucoseAnalyticsScreen(
        onBack: _closePage,
      ),
    );
  }

  void _openBloodGlucose() {
    _openPage(
      BloodGlucoseScreen(
        onBack: _closePage,
        onOpenAnalytics: _openGlucoseAnalytics,
      ),
    );
  }

  void _openOxygenAnalytics() {
    _openPage(
      OxygenAnalyticsScreen(
        onBack: _closePage,
        onOpenTracker: _openBloodOxygen,
      ),
    );
  }

  void _openBloodOxygen() {
    _openPage(
      BloodOxygenScreen(
        onBack: _closePage,
        onOpenAnalytics: _openOxygenAnalytics,
      ),
    );
  }

  void _openTemperatureAnalytics() {
    _openPage(
      TemperatureAnalyticsScreen(
        onBack: _closePage,
        onOpenTracker: _openBodyTemperature,
      ),
    );
  }

  void _openBodyTemperature() {
    _openPage(
      BodyTemperatureScreen(
        onBack: _closePage,
        onOpenAnalytics: _openTemperatureAnalytics,
      ),
    );
  }

  void _openVitalsDashboard() {
    _openPage(
      VitalsDashboardScreen(
        onBack: _closePage,
        onOpenHeartRate: _openHeartRate,
        onOpenBloodPressure: _openBloodPressure,
        onOpenBloodGlucose: _openBloodGlucose,
        onOpenBloodOxygen: _openBloodOxygen,
        onOpenBodyTemperature: _openBodyTemperature,
      ),
    );
  }

  void _openAddMedicine() {
    _openPage(
      AddMedicineScreen(
        onBack: _closePage,
        onMedicineSaved: () {
          _closePage();
          _showMessage('Medicine added successfully!');
        },
      ),
    );
  }

  void _openMedicineDashboard() {
    _openPage(
      MedicineDashboardScreen(
        onBack: _closePage,
        onAddMedicine: _openAddMedicine,
      ),
    );
  }

  void _openMoodTracker() {
    _openPage(
      MoodTrackerScreen(
        onBack: _closePage,
      ),
    );
  }

  void _openSymptomTracker() {
    _openPage(
      SymptomTrackerScreen(
        onBack: _closePage,
      ),
    );
  }

  void _openWeeklyHealthReport() {
    _openPage(
      WeeklyHealthReportScreen(
        onBack: _closePage,
        onOpenSteps: _openSteps,
        onOpenWater: _openHydrationTracker,
        onOpenSleep: _openSleepDashboard,
        onOpenNutrition: _openNutritionAnalytics,
      ),
    );
  }

  void _openMonthlyProgress() {
    _openPage(
      MonthlyProgressScreen(
        onBack: _closePage,
        onOpenSteps: _openSteps,
        onOpenNutrition: _openNutritionAnalytics,
        onOpenWater: _openHydrationTracker,
        onOpenSleep: _openSleepDashboard,
      ),
    );
  }

  Widget _healthAnalyticsWidget({
    required VoidCallback onBack,
  }) {
    return HealthAnalyticsScreen(
      onBack: onBack,
      onOpenSteps: _openSteps,
      onOpenWater: _openHydrationTracker,
      onOpenSleep: _openSleepDashboard,
      onOpenNutrition: _openNutritionAnalytics,
      onOpenWeeklyReport: _openWeeklyHealthReport,
      onOpenMonthlyProgress: _openMonthlyProgress,
      onOpenWalkingAnalytics: _openWalkingAnalytics,
      onOpenCalorieAnalytics: _openCalorieAnalytics,
      onOpenSleepAnalytics: _openSleepAnalytics,
      onOpenGlucoseAnalytics: _openGlucoseAnalytics,
      onOpenOxygenAnalytics: _openOxygenAnalytics,
      onOpenTemperatureAnalytics: _openTemperatureAnalytics,
    );
  }

  void _openActiveWorkout(String workoutName) {
    _openPage(
      ActiveWorkoutScreen(
        workoutName: workoutName,
        onBack: _closePage,
        onCompleteWorkout: () {
          if (AuthService.instance.isSignedIn) {
            FirestoreService.instance
                .addWorkoutLog(
                  name: workoutName,
                  durationSeconds: 1800,
                )
                .catchError((_) {});
          }
          _closePage();
          _showMessage(
            '$workoutName saved to your workout history!',
          );
        },
      ),
    );
  }

  void _openWorkoutDetail(String workoutName) {
    if (workoutName == 'Full Body Strength') {
      _openPage(
        FullBodyStrengthDetailScreen(
          onBack: _closePage,
          onStartWorkout: () {
            _openActiveWorkout('Full Body Strength');
          },
        ),
      );
    } else if (workoutName == 'Outdoor Walking') {
      _openPage(
        OutdoorWalkingDetailScreen(
          onBack: _closePage,
          onStartWalking: () {
            _openActiveWorkout('Outdoor Walking');
          },
        ),
      );
    } else if (workoutName == 'Morning Mobility') {
      _openPage(
        MorningMobilityDetailScreen(
          onBack: _closePage,
          onStartWorkout: () {
            _openActiveWorkout('Morning Mobility');
          },
        ),
      );
    } else {
      _showMessage(
        '$workoutName detail screen coming next',
      );
    }
  }

  void _openWorkoutLibrary() {
    _openPage(
      WorkoutLibraryScreen(
        onBack: _closePage,
        onOpenWorkoutDetail: _openWorkoutDetail,
      ),
    );
  }

  void _openWorkoutHistory() {
    _openPage(
      WorkoutHistoryScreen(
        onBack: _closePage,
      ),
    );
  }

  void _openWorkoutDashboard() {
    _openPage(
      WorkoutDashboardScreen(
        onBack: _closePage,
        onStartWorkout: _openWorkoutLibrary,
        onOpenHistory: _openWorkoutHistory,
      ),
    );
  }

  void _handleAddToDiary() {
    setState(() {
      if (_pageStack.isNotEmpty) {
        _pageStack.removeLast();
      }

      if (_pageStack.isNotEmpty) {
        _pageStack.removeLast();
      }
    });

    _showMessage(
      'Meal saved to your diary!',
    );
  }

  void _handleCapturedPhoto(String photoPath) {
    _openPage(
      FoodAnalysisResultScreen(
        photoPath: photoPath,
        onBack: _closePage,
        onAddToDiary: _handleAddToDiary,
      ),
    );
  }

  void _openFoodScanner() {
    _openPage(
      FoodPhotoScannerScreen(
        onBack: _closePage,
        onPhotoCaptured: _handleCapturedPhoto,
      ),
    );
  }

  void _openFoodDiary() {
    _openPage(
      FoodDiaryScreen(
        onBack: _closePage,
        onSearchFood: _openAddFoodManually,
        onScanMeal: _openFoodScanner,
        onEditMeals: _openAddFoodManually,
      ),
    );
  }

  void _openCalories() {
    _openPage(
      CalorieDashboardScreen(
        onBack: _closePage,
        onOpenAnalytics: _openCalorieAnalytics,
        onAddFood: _openAddFoodManually,
        onOpenFoodDiary: _openFoodDiary,
      ),
    );
  }

  void _openQuickAdd() {
    _openPage(
      QuickAddScreen(
        onBack: _closePage,
        onOpenSteps: _openSteps,
        onOpenCalories: _openFoodDiary,
        onOpenWater: _openHydrationTracker,
        onOpenWorkout: _openWorkoutDashboard,
        onOpenSleep: _openSleepDashboard,
        onOpenHeartRate: _openHeartRate,
        onOpenBloodPressure: _openBloodPressure,
        onOpenMedicine: _openMedicineDashboard,
        onOpenMood: _openMoodTracker,
      ),
    );
  }

  void _openAchievements() {
    _openPage(
      StreaksAchievementsScreen(
        onBack: _closePage,
      ),
    );
  }

  void _openGoals() {
    _openPage(
      GoalsScreen(
        onBack: _closePage,
        onOpenSteps: _openSteps,
        onOpenWater: _openHydrationTracker,
        onOpenSleep: _openSleepDashboard,
        onOpenWorkouts: _openWorkoutDashboard,
        onOpenWeight: _openWeightTracker,
        onOpenAchievements: _openAchievements,
      ),
    );
  }

  void _openHealthCalendar() {
    _openPage(
      HealthCalendarScreen(
        onBack: _closePage,
        onOpenSteps: _openSteps,
        onOpenWater: _openHydrationTracker,
        onOpenSleep: _openSleepDashboard,
        onOpenWorkouts: _openWorkoutDashboard,
        onOpenNutrition: _openNutritionAnalytics,
      ),
    );
  }

  void _openNotifications() {
    _openPage(
      NotificationsScreen(
        onBack: _closePage,
        onOpenWater: _openHydrationTracker,
        onOpenMedicine: _openMedicineDashboard,
        onOpenSteps: _openSteps,
        onOpenSleep: _openSleepDashboard,
        onOpenWorkouts: _openWorkoutDashboard,
      ),
    );
  }

  void _openConnectedDevices() {
    _openPage(
      ConnectedDevicesScreen(
        onBack: _closePage,
      ),
    );
  }

  void _openEmergencyCard() {
    _openPage(
      EmergencyHealthCardScreen(
        onBack: _closePage,
      ),
    );
  }

  void _openSettings() {
    _openPage(
      SettingsScreen(
        onBack: _closePage,
        onOpenNotifications: _openNotifications,
        onOpenConnectedDevices: _openConnectedDevices,
        onLogout: () async {
          HealthDataSync.instance.stopListening();
          await AuthService.instance.signOut();
          if (!mounted) return;
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) => const LoginScreen(),
            ),
            (route) => false,
          );
        },
      ),
    );
  }

  Widget _trackHub() {
    return TrackHubScreen(
      onOpenSteps: _openSteps,
      onOpenCalories: _openCalories,
      onOpenWater: _openHydrationTracker,
      onOpenSleep: _openSleepDashboard,
      onOpenWorkouts: _openWorkoutDashboard,
      onOpenWeight: _openWeightTracker,
      onOpenBMI: _openBmiTracker,
      onOpenVitals: _openVitalsDashboard,
      onOpenHeartRate: _openHeartRate,
      onOpenBloodPressure: _openBloodPressure,
      onOpenBloodGlucose: _openBloodGlucose,
      onOpenBloodOxygen: _openBloodOxygen,
      onOpenTemperature: _openBodyTemperature,
      onOpenMedicine: _openMedicineDashboard,
      onOpenMood: _openMoodTracker,
      onOpenSymptoms: _openSymptomTracker,
    );
  }

  Widget _tabContent() {
    switch (_selectedIndex) {
      case 0:
        return HomeDashboardScreen(
          onOpenSteps: _openSteps,
          onOpenCalories: _openCalories,
          onOpenWater: _openHydrationTracker,
          onOpenSleep: _openSleepDashboard,
          onOpenHeartRate: _openHeartRate,
          onOpenNotifications: _openNotifications,
          onSelectTab: _selectTab,
        );

      case 1:
        return _trackHub();

      case 3:
        return _healthAnalyticsWidget(
          onBack: () => _selectTab(0),
        );

      case 4:
        return ProfileScreen(
          onBack: () => _selectTab(0),
          onOpenSettings: _openSettings,
          onOpenNotifications: _openNotifications,
          onOpenConnectedDevices: _openConnectedDevices,
          onOpenEmergencyCard: _openEmergencyCard,
          onOpenGoals: _openGoals,
          onOpenHealthCalendar: _openHealthCalendar,
        );

      default:
        return const SizedBox.shrink();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isActiveWorkout =
        _pageStack.isNotEmpty &&
            _pageStack.last is ActiveWorkoutScreen;

    return PopScope(
      canPop: _pageStack.isEmpty && _selectedIndex == 0,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;

        if (_pageStack.isNotEmpty) {
          _closePage();
        } else if (_selectedIndex != 0) {
          _selectTab(0);
        }
      },
      child: Scaffold(
        backgroundColor: background,
        body: SafeArea(
          child: _pageStack.isNotEmpty
              ? _pageStack.last
              : _tabContent(),
        ),
        bottomNavigationBar: isActiveWorkout
            ? null
            : HealthBottomNav(
          selectedIndex: _selectedIndex,
          onTabSelected: _selectTab,
          onQuickAdd: _openQuickAdd,
        ),
      ),
    );
  }
}
