import "package:echo_vision_version1/config/app_route.dart";
import "package:echo_vision_version1/home.dart";
import "package:echo_vision_version1/pages/intropages/final_page.dart";
import "package:echo_vision_version1/pages/intropages/intro_page1.dart";
import "package:echo_vision_version1/pages/intropages/intro_page2.dart";
import "package:echo_vision_version1/pages/intropages/intro_page3.dart";
import "package:flutter/material.dart";
import "package:flutter_tts/flutter_tts.dart";
import "package:smooth_page_indicator/smooth_page_indicator.dart";


class OnboardingScreen extends StatefulWidget {
  OnboardingScreen({super.key});

  //Controller 

  @override
  State<OnboardingScreen> createState() => _OnboardingScrennState();
}


class _OnboardingScrennState extends State<OnboardingScreen> {
FlutterTts ftts = FlutterTts();
  int pageCount = 0;

  PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    
    
    
    List<Widget> onBoardingPages =  [
      const IntroPage1(),
      const IntroPage2(),
      IntroPage3(),
    ];

    late int numberofPages = onBoardingPages.length;

    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      
      appBar: AppBar(
        elevation: 0,
        title: Align(alignment: Alignment.center,
        child: Text("Echo Vision", 
        style: TextStyle(color: Colors.blue, 
        fontWeight: FontWeight.bold), 
        textAlign: TextAlign.center,))
      ),
      body: LayoutBuilder(builder: (context, constraints) {
        return Column(
          children: [
            SizedBox(
              
              height: constraints.maxHeight * 0.86,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: constraints.maxHeight*0.7,
                    child: PageView(
                      controller: _pageController,
                      onPageChanged: (index) => setState(() {
                        pageCount = index+1;
                      }),
                      children: onBoardingPages,
                    ),
                  ),
                  Container(
                    alignment: Alignment.center,
                    child: SmoothPageIndicator(
                      controller: _pageController,
                      count: onBoardingPages.length,
                      effect: ScaleEffect(
                        activeDotColor: Colors.black,
                        dotColor: Colors.grey.shade100,
                        scale: 0.6,
                      ),
                    ),
                  ),
                   SizedBox(
                    height: constraints.maxHeight*0.02,
                  )
                ],
              ),
            ),
            pageCount != onBoardingPages.length 
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      GestureDetector(
                        onTap: () => _pageController.animateToPage(onBoardingPages.length-1, duration: Duration(milliseconds: 500), curve: Curves.easeOut),
                        child: ElevatedButton(
                          style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.all<Color>(
                              Colors.white30,
                            ),
                            shape: MaterialStateProperty.all<
                                RoundedRectangleBorder>(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30.0),
                              ),
                            ),
                          ),
                          onPressed: null,
                          child: const Text(
                            "SKIP",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => _pageController.nextPage(
                            duration: const Duration(milliseconds: 500),
                            curve: Curves.easeIn),
                        child: ElevatedButton(
                          style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.all<Color>(
                              Colors.lightBlue,
                            ),
                            shape: MaterialStateProperty.all<
                                RoundedRectangleBorder>(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30.0),
                              ),
                            ),
                          ),
                          onPressed: null,
                          child: const Text(
                            "NEXT",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed:()=> Navigator.of(context).pushReplacementNamed(AppRoute.home),
                        style: ButtonStyle(
                          minimumSize: MaterialStateProperty.all<Size>(
                            const Size(200, 50),
                          ),
                          maximumSize: MaterialStateProperty.all<Size>(
                            const Size(300, 200),
                          ),
                          backgroundColor: MaterialStateProperty.all<Color>(
                            Colors.lightBlue,
                          ),
                          shape:
                              MaterialStateProperty.all<RoundedRectangleBorder>(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30.0),
                            ),
                          ),
                        ),
                        child: const Text(
                          "GET STARTED",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
          ],
        );
      }),
    );
  }
}






