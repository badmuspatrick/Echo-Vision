import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Learning extends StatefulWidget {
  const Learning({super.key});

  @override
  State<Learning> createState() => _LearningState();
}

class _LearningState extends State<Learning> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: SizedBox(width: double.infinity, child: ElevatedButton(onPressed: (){}, child: const Text("Listen to Guide", style: TextStyle(color: Colors.black)))),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 2.0,
        leading: IconButton(onPressed: (){}, icon: const Icon(Icons.arrow_back)),
        title: const Align(alignment: Alignment.center, child:  Text("Using Echo Vision")),
      ),

      body:  SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * .25,
              width: double.infinity,
              child: Image.asset("Assets/images/guide1.png", width: double.infinity,),
               ),
               const Padding(padding: EdgeInsets.all(15), child: Align(alignment: Alignment.centerLeft, child: Text("Short Text", style: TextStyle(fontSize: 24, color: Colors.white),),
               ),
               ),
               const Padding(padding: EdgeInsets.only(left: 12, right: 12, bottom: 12),child: Text("Hold your phone about 5 inches above the text and capture. The app will read out the text for you.", style: TextStyle(color: Colors.white),)),
               SizedBox(
              height: MediaQuery.of(context).size.height * .25,
              width: double.infinity,
              child: Image.asset("Assets/images/guide2.png", width: double.infinity,),
               ),
               const Padding(padding: EdgeInsets.all(15), child: Align(alignment: Alignment.centerLeft, child: Text("Identify Product", style: TextStyle(fontSize: 24, color: Colors.white),),
               ),
               ),
               const Padding(padding: EdgeInsets.only(left: 12, right: 12, bottom: 12),child: Text("Hold your product about 5 inches away from the phone and capture. The app will read out the text for you.", style: TextStyle(color: Colors.white),)),
          ],
        ),
      ),
    );
  }
}