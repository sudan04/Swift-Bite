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
  int pageNo = 1;
  final _controller = PageController();

  @override
  Widget build(BuildContext context) {
    final appPallete = AppPalette.of(context);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    _controller.jumpToPage(2);
                  },
                  child: Text(
                    "Skip",
                    style: TextStyle(
                      color: appPallete.textSecondary,
                      fontSize: 20,
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: ResponsiveContent(
                maxWidth: 700,
                child: Container(
                  margin: EdgeInsets.symmetric(vertical: 30, horizontal: 12),
                  padding: EdgeInsets.all(12),
                  child: PageView(
                    onPageChanged: (index) {
                      setState(() {
                        pageNo = index;
                      });
                    },
                    controller: _controller,
                    children: [
                      OnboardingFirstScreen(),
                      OnboardingSecondScreen(),
                      OnboardingThirdScreen(),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomSheet: SafeArea(
        top: false,
        child: ResponsiveContent(
          maxWidth: 700,
          child: SizedBox(
            height: 150,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SmoothPageIndicator(
                    controller: _controller,
                    count: 3,
                    effect: JumpingDotEffect(
                      dotHeight: 20,
                      dotWidth: 20,
                      dotColor: appPallete.brandOrangeMid,
                      activeDotColor: appPallete.brandOrange,
                      verticalOffset: 10,
                    ),
                  ),

                  SizedBox(height: 25),
                  Row(
                    children: [
                      if (pageNo != 0) ...[
                        OnboardingBackButton(
                          onTap: () => _controller.previousPage(
                            duration: Duration(milliseconds: 300),
                            curve: Curves.easeIn,
                          ),
                        ),
                        SizedBox(width: 20),
                      ],
                      pageNo == 2
                          ? OnboardingNextButton(
                              isGetStartedButton: true,
                              onTap: () async {
                                SharedPrefsService.setOnboardingCompleted();
                                Navigator.of(context).pushReplacement(
                                  MaterialPageRoute(
                                    builder: (context) => LoginScreen(),
                                  ),
                                );
                              },
                            )
                          : OnboardingNextButton(
                              onTap: () => _controller.nextPage(
                                duration: Duration(milliseconds: 300),
                                curve: Curves.easeIn,
                              ),
                            ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
