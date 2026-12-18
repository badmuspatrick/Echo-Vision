import 'dart:async';

import 'package:echo_vision_version1/new_onboarding_pages/page.dart';
import 'package:echo_vision_version1/pages/intropages/intro_page1.dart';
import 'package:echo_vision_version1/pages/intropages/intro_page2.dart';
import 'package:echo_vision_version1/pages/intropages/intro_page3.dart';
import 'package:flutter/material.dart';
import 'package:echo_vision_version1/home.dart';

class Onbording extends StatefulWidget {
  @override
  _OnbordingState createState() => _OnbordingState();
}

class _OnbordingState extends State<Onbording> {
  int currentIndex = 0;
  final PageController _pageController = PageController(initialPage: 0);
   int _currentPage = 0;
  final int _numPages = 3; // Assuming you have 3 pages
  Timer? _timer;

  @override
  void initState() {
     super.initState();
    _timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      if (_currentPage < _numPages - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }

      _pageController.animateToPage(
        _currentPage,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    });
  }

  @override
 void dispose() {
    _pageController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> onBoardingPages = const [
     Pages(text: "WELCOME TO ECHOVISION", image: "Assets/images/apple.png", description: "Hello there"),
              Pages(text: "WELCOME TO ECHOVISION", image: "Assets/images/apple.png", description: "Hello there"),
              Pages(text: "WELCOME TO ECHOVISION", image: "Assets/images/apple.png", description: "Hello there"),
    ];
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: PageView.builder(
                controller: _pageController,
                itemCount: onBoardingPages.length,
                onPageChanged: (int index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                itemBuilder: (_, i) {
                  return Padding(
                    padding: const EdgeInsets.all(40),
                    child: Column(
                      children: [
                        onBoardingPages[i]
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
          Container(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                onBoardingPages.length,
                (index) => buildDot(index, context),
              ),
            ),
          ),
          Container(
            height: 60,
            margin: EdgeInsets.all(40),
            width: double.infinity,
            child: ElevatedButton(
              child: Text(
                  currentIndex == onBoardingPages.length - 1 ? "Continue" : "Next"),
              onPressed: () {
                if (currentIndex == onBoardingPages.length - 1) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Home(),
                    ),
                  );
                }
                _pageController.nextPage(
                  duration: Duration(milliseconds: 100),
                  curve: Curves.bounceIn,
                );
              },
              // STYLE HERE 
              style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).primaryColor, // Button color
              disabledForegroundColor: Colors.white.withOpacity(0.38), disabledBackgroundColor: Colors.white.withOpacity(0.12),
              shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20), // Button border radius
              ), // Text color
  ),
            ),
          )
        ],
      ),
    );
  }

  Container buildDot(int index, BuildContext context) {
    return Container(
      height: 10,
      width: currentIndex == index ? 25 : 10,
      margin: EdgeInsets.only(right: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Theme.of(context).primaryColor,
      ),
    );
  }
}