
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'main_navigation_screen.dart';
import 'welcome_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  static const Color background = Color(0xFFFFF4EF);
  static const Color primary = Color(0xFFFF6938);
  static const Color darkText = Color(0xFF263344);
  static const Color secondaryText = Color(0xFF687587);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final screenHeight = constraints.maxHeight;

            return SingleChildScrollView(
              child: SizedBox(
                height: screenHeight,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: Stack(
                    children: [
                      Positioned(
                        top: screenHeight * 0.24,
                        left: 0,
                        right: 0,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 110,
                              height: 110,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(28),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(
                                      alpha: 0.04,
                                    ),
                                    blurRadius: 20,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.favorite_border_rounded,
                                size: 59,
                                color: darkText,
                              ),
                            ),
                            const SizedBox(height: 18),
                            const Text(
                              'HEALTH',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: 'Roboto',
                                fontSize: 37,
                                fontWeight: FontWeight.w400,
                                letterSpacing: 2.5,
                                color: darkText,
                                height: 1.2,
                              ),
                            ),
                            const Text(
                              'TRACKER',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: 'Roboto',
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 3.0,
                                color: secondaryText,
                                height: 1.5,
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'Live well, in your own rhythm.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: 'Roboto',
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                                height: 3,
                                color: secondaryText,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        top: screenHeight * 0.60,
                        left: 15,
                        right: 15,
                        child: SizedBox(
                          height: 45,
                          child: ElevatedButton(
                            onPressed: () {
                              final signedIn = AuthService.instance.isSignedIn;
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => signedIn
                                      ? const MainNavigationScreen()
                                      : const WelcomeScreen(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primary,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              padding: EdgeInsets.zero,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'Begin your journey',
                              style: TextStyle(
                                fontFamily: 'Roboto',
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.2,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
