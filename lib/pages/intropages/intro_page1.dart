import 'package:echo_vision_version1/machine_tasks/language.dart';
import 'package:echo_vision_version1/styles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class IntroPage1 extends StatefulWidget {

 const IntroPage1 ({super.key});
 
  @override
  State<IntroPage1> createState() => _MyIntroPage1State();
}



class _MyIntroPage1State extends State<IntroPage1> {
  FlutterTts ftts = FlutterTts();

  @override
  void initState() {
    super.initState();
    Language t = Language("Welcome to Echo Vision, an app that was built to aid visually impaired individuals be independent. The tutorial for this app in audio and text shall be comprehensively discussed in the next onboarding page.");
    t.speak();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      width: double.infinity,
      child: SafeArea(
        child: Column(
          children: [ 
            const Text("See the World Uniquely.",
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
            const Text("Be Independent.",
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.w600), textAlign: TextAlign.center),
            const Spacer(),
            Image.asset("Assets/images/onboarding1.png",
             height: 300,
             ),
             const SizedBox(height: 16),
             const Spacer(), 
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    ftts.stop();
    super.dispose();
  }
}













//return Scaffold(
    //   appBar: AppBar(
    //     title: const Text("Learn the basics"),
    //     elevation: 0,
    //     backgroundColor: Colors.black,
    //     foregroundColor: Colors.white,
    //     leading: IconButton(icon:const Icon(Icons.cancel),
    //     onPressed: (){},)
    //   ),

    //   body: Column(
    //     children: [
    //       SizedBox(
    //         height: MediaQuery.of(context).size.height * 0.3, 
    //         width: double.infinity,
    //         child: Image.asset("Assets/images/image.png"),
    //       )
    //     ],
    //   ), 
    // );