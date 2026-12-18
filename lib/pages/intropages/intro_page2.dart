import 'package:echo_vision_version1/machine_tasks/language.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class IntroPage2 extends StatefulWidget {
  const IntroPage2({super.key});

  @override
  State<IntroPage2> createState() => _IntroPage2State();
}

class _IntroPage2State extends State<IntroPage2> {
  late VideoPlayerController _vcontroller;

  @override 
  void initState(){
    super.initState();
    _vcontroller = VideoPlayerController.asset("Assets/videos/tutorial.mov") 
    ..initialize().then((_){
      setState(() {});
        _vcontroller.play(); 
        Language t = Language(" The app's homepage features a button to capture objects, which will then generate a description of the object in audio output in a matter of seconds. Users can also ask the app for more information, though it's worth mentioning that the answers may not always be fully accurate. Nonetheless, this app offers a convenient and fun way to discover more about the world around us.");
        t.speak();
    });
  }
  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
      alignment: Alignment.center,
      child: SafeArea(child: 
      Column(
        children: [
          SizedBox(height: 20),
          const  Text("Watch and Listen to a Short Tutorial video", style: TextStyle(fontSize: 22, 
          fontWeight: FontWeight.bold,),
          textAlign: TextAlign.center,), 
            Spacer(),
          SizedBox(
            height: 250,
            child: Expanded(
              child: VideoPlayer(_vcontroller),
            ),
          ),
            const Spacer(),
            
        ],
      ))
    );
  }
    @override
  void dispose() {
    _vcontroller.dispose();
    super.dispose();
    }
}