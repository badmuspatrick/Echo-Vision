import 'package:echo_vision_version1/imagePicker.dart';
import 'package:echo_vision_version1/pages/functionPages/camera.dart';
import 'package:echo_vision_version1/pages/functionPages/chat.dart';
import 'package:echo_vision_version1/pages/functionPages/chat2.dart';
import 'package:echo_vision_version1/pages/functionPages/tutorial.dart';
// import 'package:echo_vision_version1/pages/functionPages/tutorial.dart';
import 'package:flutter/material.dart';


class Home extends StatefulWidget {
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
   int currentIndex = 1;
  bool currentState = true;
   final pages = [
    Tutorial(),
    ImageGen(),
    Chat2(),
    
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex], 
      bottomNavigationBar: SizedBox(
        height: 80,
        child: BottomNavigationBar(
          items: const [
          BottomNavigationBarItem(icon: Icon(Icons.accessibility), label: 'Tutorial'),
          BottomNavigationBarItem(icon: Icon(Icons.camera_alt), label: 'AI Capture'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'AI Chat'),
         // BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
        selectedItemColor: Colors.blue,
        type: BottomNavigationBarType.fixed,
        currentIndex: currentIndex,
        onTap: (index){
          setState(() {
              currentIndex = index;
              currentState = true;
          });
        },
        showSelectedLabels: currentState,
        showUnselectedLabels: false,
        backgroundColor: Colors.white,
        ),
      ),
    );
  }
}