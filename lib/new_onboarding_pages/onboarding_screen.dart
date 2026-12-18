import 'dart:async';

import 'package:echo_vision_version1/new_onboarding_pages/page.dart';
import 'package:flutter/material.dart';

class OnBoarding extends StatefulWidget {
  const OnBoarding({super.key});

  @override
  State<OnBoarding> createState() => _OnBoardingState();
}

class _OnBoardingState extends State<OnBoarding> {
  final PageController _pageController = PageController(initialPage: 0);
   int _currentPage = 0;
  final int _numPages = 3; // Assuming you have 3 pages
  Timer? _timer;

   @override
  void initState() {
    super.initState();
  }

    




  @override
   @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        children: [Pages(text: "Hello", image: "image", description: "Hello there")],
      ),
    );
  }
}