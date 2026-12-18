import 'package:custom_clippers/custom_clippers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_conditional_rendering/flutter_conditional_rendering.dart';

class Info extends StatelessWidget {
    Info({super.key, required this.isSentByMe, this.text});
   bool isSentByMe;
  final  String? text;
  @override
  Widget build(BuildContext context) {
    return  Column(

      crossAxisAlignment: isSentByMe? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Padding(
          padding: isSentByMe? 
          const EdgeInsets.only(top:20, left:80) 
          : const EdgeInsets.only(top: 20, right: 80), 
        child: Expanded(
          flex: 1,
          child: ClipPath(
            clipper: isSentByMe?
            LowerNipMessageClipper(MessageType.send): UpperNipMessageClipper(MessageType.receive),
            child: Container( 
              padding: const EdgeInsets.only(left: 20, top: 10, bottom: 25, right: 20), 
              decoration: const BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFF113953),
                    spreadRadius: 2, 
                    blurRadius: 20, 
                    offset:  Offset(3, 3),
                  ),
                ]    
          ),
          child: Text(text!, style: const TextStyle(fontSize: 20, color: Colors.white),),
          ),
              ),
        ),),],
    );
  }
}