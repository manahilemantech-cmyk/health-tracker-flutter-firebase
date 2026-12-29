import 'package:flutter/material.dart';
import 'nutrition_onboarding_screen.dart';

class FitnessOnboardingScreen extends StatefulWidget {
  const FitnessOnboardingScreen({super.key});

  @override
  State<FitnessOnboardingScreen> createState() =>
      _FitnessOnboardingScreenState();
}

class _FitnessOnboardingScreenState
    extends State<FitnessOnboardingScreen> {
  static const Color background = Color(0xFFF5F6F8);
  static const Color darkText = Color(0xFF252E3D);
  static const Color secondaryText = Color(0xFF727D8D);
  static const Color orange = Color(0xFFFF6938);

  final PageController _pageController = PageController();

  int currentPage = 0;

  final List<Map<String, String>> fitnessPages = [
    {
      'image': 'assets/images/fitness_images/fitness_walking.png',
      'title': 'Movement that meets\nyou where you are.',
      'description':
      'Track your daily steps and enjoy moving at your own pace.',
    },
    {
      'image': 'assets/images/fitness_images/fitness_workout.png',
      'title': 'Make every workout\ncount.',
      'description':
      'Track your workouts and build healthy habits, one day at a time.',
    },
  ];

  void nextPage() {
    if (currentPage < fitnessPages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const NutritionOnboardingScreen(),
        ),
      );
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final page = fitnessPages[currentPage];

    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Column(
          children: [
            // Illustration area
            // Illustration area
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xFFFFF7F0),
                          Color(0xFFF5F6F8),
                        ],
                      ),
                    ),
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: fitnessPages.length,
                      onPageChanged: (index) {
                        setState(() {
                          currentPage = index;
                        });
                      },
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.fromLTRB(
                            12,
                            65,
                            12,
                            12,
                          ),
                          child: Image.asset(
                            fitnessPages[index]['image']!,
                            fit: BoxFit.contain,
                            alignment: Alignment.center,
                            errorBuilder: (context, error, stackTrace) {
                              debugPrint('Fitness image error: $error');

                              return const Center(
                                child: Icon(
                                  Icons.image_not_supported_outlined,
                                  size: 60,
                                  color: secondaryText,
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ),

                  // App branding
                  Positioned(
                    top: 20,
                    left: 20,
                    child: Row(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.favorite_border_rounded,
                            color: orange,
                            size: 25,
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          'HEALTH TRACKER',
                          style: TextStyle(
                            fontFamily: 'Roboto',
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.5,
                            color: darkText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Bottom information card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(
                22,
                22,
                22,
                24,
              ),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Page indicators
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      fitnessPages.length,
                          (index) {
                        return AnimatedContainer(
                          duration: const Duration(
                            milliseconds: 250,
                          ),
                          margin: const EdgeInsets.symmetric(
                            horizontal: 4,
                          ),
                          width: currentPage == index ? 24 : 6,
                          height: 5,
                          decoration: BoxDecoration(
                            color: currentPage == index
                                ? orange
                                : const Color(0xFFE0E3E8),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 22),

                  // Heading
                  Text(
                    page['title']!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: 'Roboto',
                      fontSize: 27,
                      fontWeight: FontWeight.w700,
                      height: 1.17,
                      letterSpacing: -0.8,
                      color: darkText,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Description
                  Text(
                    page['description']!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: 'Roboto',
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      height: 1.55,
                      color: secondaryText,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Continue button
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: nextPage,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: orange,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Text(
                        currentPage == fitnessPages.length - 1
                            ? 'Get Started'
                            : 'Continue',
                        style: const TextStyle(
                          fontFamily: 'Roboto',
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}