import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:tasky_app/features/auth/ui/view/login_screen.dart';
import '../../data/other/onboarding_list.dart';
import '../widgets/custom_animated_widget.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  static const routeName = 'OnBoardingScreen';

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  PageController controller = PageController();

  int index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFFFFFF),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 38.0, vertical: 80.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 250,
                child: PageView.builder(
                  controller: controller,
                  onPageChanged: (value) {
                    setState(() {
                      index = value;
                    });
                  },
                  itemCount: onboardingList.length,
                  itemBuilder: (context, index) => CustomAnimatedWidget(
                    delay: index,
                    index: index,
                    child: Image.asset(onboardingList[index].image),
                  ),
                ),
              ),
              //! indicator
               SizedBox(height: 23),
              SmoothPageIndicator(
                controller: controller,
                count: 3,
                effect: ExpandingDotsEffect(
                  spacing: 10,
                  radius: 56,
                  dotWidth: 10,
                  dotHeight: 4,
                  dotColor: Color(0xffAFAFAF),
                  activeDotColor: Color(0xff5F33E1),
                  expansionFactor: 2
                ),
              ),
              SizedBox(height: 50),
              //! Title
              CustomAnimatedWidget(
                delay: 600,
                index: index,
                child: Column(
                  children: [
                    Text(
                      onboardingList[index].title,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xff24252C),
                        fontSize: 32,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 24),
                    Text(
                      onboardingList[index].description,
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xff6E6A7C),
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              //SizedBox(height: 100),

            ],
          ),
        ),
      ),
      floatingActionButton:  Padding(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: MaterialButton(
          onPressed: () {
            if (index < onboardingList.length - 1) {
              controller.nextPage(
                duration: Duration(milliseconds: 500),
                curve: Curves.easeIn,
              );
            } else {
              Navigator.of(
                context,
              ).pushReplacementNamed(LoginScreen.routeName);
            }
          },
          color: Color(0xff5F33E1),
          height: 48,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          padding: EdgeInsets.all(16),
          child: Text(
            index < onboardingList.length - 1
                ? 'Next'
                : 'Get Started',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
