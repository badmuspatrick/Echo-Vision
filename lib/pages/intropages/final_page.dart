
import 'package:echo_vision_version1/pages/functionPages/camera.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class FinalPage extends StatelessWidget {
  const FinalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: false,
        leading: const Padding(padding: EdgeInsets.only(top: 16, left: 16),
        child:   CircleAvatar(
                radius: 20,
                backgroundImage: AssetImage("Assets/images/image2.png"),
                ),),   
         
        ),
        body:  Padding(
          padding: const EdgeInsets.only(left: 12, right: 12, bottom: 15, top: 40),
          child:  Expanded(
            child: Column(
              children: [const Align(
                alignment: Alignment.center, child: Text("How can I help you today?", style: TextStyle(
                  color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold
                ),
                ),
                ), 
               const SizedBox(height: 15),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(onPressed: (){}, 
                  style: ElevatedButton.styleFrom(foregroundColor: Colors.white, backgroundColor: const Color.fromARGB(255, 3, 75, 139), shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(20)))),
                  child:  const Text("Describe an object", style: TextStyle(fontSize: 20),), 
                  ),
                ), 
                const SizedBox(height: 15),
                TextButton(onPressed: (){}, 
                style: TextButton.styleFrom(foregroundColor: const Color.fromARGB(255, 226, 222, 222)),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Read Text", style: TextStyle(fontSize: 20),),
                    Icon(Icons.arrow_right_alt_sharp)
                  ],
                ),
                ),
                    const SizedBox(height: 15),
                TextButton(onPressed: (){}, 
                style: TextButton.styleFrom(foregroundColor: const Color.fromARGB(255, 226, 222, 222)),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Identify Product", style: TextStyle(fontSize: 20),),
                    Icon(Icons.arrow_right_alt_sharp)
                  ],
                  
                ),
                ),
                const SizedBox(height: 15),
                TextButton(onPressed: (){}, 
                style: TextButton.styleFrom(foregroundColor: const Color.fromARGB(255, 226, 222, 222)),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Call a friend", style: TextStyle(fontSize: 20),),
                    Icon(Icons.arrow_right_alt_sharp)
                ],
            ),
          ),
          const Spacer(), 
          SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(onPressed: (){}, 
                  style: ElevatedButton.styleFrom(foregroundColor: Colors.white, backgroundColor: const Color.fromARGB(255, 66, 82, 96), shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(20)))),
                  child:  const Text("Settings", style: TextStyle(fontSize: 20),), 
                  ),
                ), 
        ]),
        ),
        ),
        );
  }
}