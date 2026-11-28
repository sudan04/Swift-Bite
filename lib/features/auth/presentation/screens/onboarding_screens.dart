import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:swift_bite/core/common/widgets/responsive_content.dart';
import 'package:swift_bite/core/services/SharedPrefsService.dart';
import 'package:swift_bite/core/theme/app_palette.dart';
import 'package:swift_bite/features/auth/presentation/screens/login_screen.dart';
import 'package:swift_bite/features/auth/presentation/widgets/onboarding_back_button.dart';
import 'package:swift_bite/features/auth/presentation/widgets/onboarding_first_screen.dart';
import 'package:swift_bite/features/auth/presentation/widgets/onboarding_next_button.dart';
import 'package:swift_bite/features/auth/presentation/widgets/onboarding_second_screen.dart';
import 'package:swift_bite/features/auth/presentation/widgets/onboarding_third_screen.dart';

class OnboardingScreens extends StatefulWidget {
  const OnboardingScreens({super.key});

  @override
  State<OnboardingScreens> createState() => _OnboardingScreensState();
}

class _OnboardingScreensState extends State<OnboardingScreens> {
  int pageNo = 0;
  final _controller = PageController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finishOnboarding() async {
    await SharedPrefsService.setOnboardingCompleted();
    if (!mounted) return;

    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => const LoginScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              height: 48,
              child: ResponsiveContent(
                maxWidth: 700,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: pageNo < 2
                      ? TextButton(
                          onPressed: _finishOnboarding,
                          child: Text(
                            'Skip',
                            style: TextStyle(
                              color: palette.textSecondary,
                              fontSize: 16,
                            ),
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
              ),
            ),
            Expanded(
              child: ResponsiveContent(
                maxWidth: 700,
                child: PageView(
                  onPageChanged: (index) => setState(() => pageNo = index),
                  controller: _controller,
                  children: const [
                    OnboardingFirstScreen(),
                    OnboardingSecondScreen(),
                    OnboardingThirdScreen(),
                  ],
                ),
              ),
            ),
            ResponsiveContent(
              maxWidth: 700,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(30, 12, 30, 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: SmoothPageIndicator(
                        controller: _controller,
                        count: 3,
                        effect: ExpandingDotsEffect(
                          dotHeight: 8,
                          dotWidth: 8,
                          spacing: 8,
                          expansionFactor: 3,
                          dotColor: palette.brandOrangeMid,
                          activeDotColor: palette.brandOrange,
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),
                    Row(
                      children: [
                        if (pageNo > 0) ...[
                          OnboardingBackButton(
                            onTap: () => _controller.previousPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            ),
                          ),
                          const SizedBox(width: 12),
                        ],
                        if (pageNo == 2)
                          OnboardingNextButton(
                            isGetStartedButton: true,
                            onTap: _finishOnboarding,
                          )
                        else
                          OnboardingNextButton(
                            onTap: () => _controller.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
