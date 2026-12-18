import 'package:echo_vision_version1/config/app_route.dart';
import 'package:flutter/material.dart';

class Tutorial extends StatefulWidget {
  const Tutorial({super.key});

  @override
  State<Tutorial> createState() => _TutorialState();
}

class _TutorialState extends State<Tutorial> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Align(alignment: Alignment.center,child: const Text("Learn the basics", textAlign: TextAlign.center,)),
        elevation: 0,
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        leading: IconButton(icon:const Icon(Icons.cancel),
        onPressed: (){},)
      ),

      body: Column(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.3, 
            width: double.infinity,
            child: Image.asset("Assets/images/onboarding1.png", ),
          ),
          const Align(
            alignment: Alignment.center,
            child: Text("Point the camera to an object", style: TextStyle(
              fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white,
            ),),
          ),
          const Align(
            alignment: Alignment.center,
            child: Text("to Identify it.", style: TextStyle(
              fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white,
            ),),
          ),
          const SizedBox(height: 12),
          const Padding(padding: EdgeInsets.all(12), child:  Align(alignment: Alignment.centerLeft, child:  Text("How it works", style: TextStyle(fontSize: 22, color: Colors.white, fontWeight: FontWeight.bold))
          ,),
          ),
          
           Row(
            children: [
              Padding(
                padding: EdgeInsets.all(16),
                child: Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), 
                  color: Colors.grey),
                  child: const Icon(Icons.search),
                ),
              ),
               Column(
                children: [
                   TextButton(onPressed: (){}, child: const Text("1. Point your camera at an item", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),),
                   TextButton(onPressed: (){}, child:const Text("3. Listen to the description", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),),
                   TextButton(onPressed: (){}, child:const Text("2. Tap the button to take picture", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),),
               ],
              )
            ],
          ), 
          Row(children: [
            Padding(
              padding: EdgeInsets.all(10),
              child: ElevatedButton(onPressed: (){
                Navigator.pushNamed(context, AppRoute.main);
              } 
              , child: const Text(
                "Start"
              ), 
              style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 3, 136, 244), foregroundColor: Colors.white,),
              ),
            ), 
            Padding(
              padding: EdgeInsets.only(left: MediaQuery.of(context).size.width * 0.5),
              child: ElevatedButton(
                onPressed: (){},
                child: const Text("Cancel"),
              ),
            )
          ],)
        ],
      ), 
    );
  }
}