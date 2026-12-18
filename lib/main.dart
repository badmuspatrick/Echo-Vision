import 'package:echo_vision_version1/camera_widget.dart';
import 'package:echo_vision_version1/config/app_route.dart';
import 'package:echo_vision_version1/pages/ConfigPage/guide_page.dart';
import 'package:echo_vision_version1/pages/functionPages/chat2.dart';
import 'package:echo_vision_version1/pages/functionPages/mic.dart';
import 'package:echo_vision_version1/pages/intropages/final_page.dart';
import 'package:flutter/material.dart';

void main() { 
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return   MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepOrange,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      initialRoute: AppRoute.login,
      routes:AppRoute.pages,  
      
      
      
      
       
    
    );
  }
}
  
