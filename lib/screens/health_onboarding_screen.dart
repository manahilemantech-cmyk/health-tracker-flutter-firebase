import 'package:flutter/material.dart';
import 'fitness_onboarding_screen.dart';

class HealthTrackingScreen extends StatefulWidget {
  const HealthTrackingScreen({super.key});

  @override
  State<HealthTrackingScreen> createState() =>
      _HealthTrackingScreenState();
}

class _HealthTrackingScreenState
    extends State<HealthTrackingScreen> {
  static const Color background = Color(0xFFF5F6F8);
  static const Color darkText = Color(0xFF252E3D);
  static const Color secondaryText = Color(0xFF727D8D);
  static const Color orange = Color(0xFFFF6938);

  final PageController _pageController = PageController();

  int currentPage = 0;

  final List<Map<String, String>> onboardingPages = [
    {
      'image': 'assets/images/health_images/health_tracking.png',
      'title': 'Build awareness, one day at a time.',
      'description':
      'Record the moments that matter and understand your rhythm without pressure.',
    },
    {
      'image': 'assets/images/health_images/daily_wellness.png',
      'title': 'Small habits, healthier days.',
      'description':
      'Track your daily activities and build healthy habits at your own pace.',
    },
    {
      'image': 'assets/images/health_images/sleep_mood.png',
      'title': 'Understand your daily rhythm.',
      'description':
      'Notice your sleep and mood patterns to take better care of yourself.',
    },
  ];

  void nextPage() {
    if (currentPage < onboardingPages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const FitnessOnboardingScreen(),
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
    final page = onboardingPages[currentPage];

    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Column(
          children: [
            // Image section
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Background
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xFFD8DADF),
                          Color(0xFFF5F6F8),
                        ],
                      ),
                    ),
                  ),

                  // Swipeable images
                  PageView.builder(
                    controller: _pageController,
                    itemCount: onboardingPages.length,
                    onPageChanged: (index) {
                      setState(() {
                        currentPage = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      return SizedBox.expand(
                        child: Image.asset(
                          onboardingPages[index]['image']!,
                          fit: BoxFit.cover,
                          alignment: Alignment.center,
                          errorBuilder: (context, error, stackTrace) {
                            debugPrint(
                              'Image error: ${onboardingPages[index]['image']}',
                            );
                            debugPrint('$error');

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

                  // Branding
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
                24,
                20,
                24,
                24,
              ),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(32),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Page indicators
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      onboardingPages.length,
                          (index) {
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          margin: const EdgeInsets.symmetric(
                            horizontal: 3,
                          ),
                          width: currentPage == index ? 28 : 6,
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

                  const SizedBox(height: 18),

                  // Heading
                  Text(
                    page['title']!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: 'Roboto',
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      height: 1.18,
                      letterSpacing: -0.5,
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
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      height: 1.55,
                      color: secondaryText,
                    ),
                  ),

                  const SizedBox(height: 18),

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
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: Text(
                        currentPage == onboardingPages.length - 1
                            ? 'Get Started'
                            : 'Continue',
                        style: const TextStyle(
                          fontFamily: 'Roboto',
                          fontSize: 15,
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