import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Pages extends StatelessWidget {
  const Pages({super.key, required this.text, required this.image, required this.description});

  final String image;
  final String description;
  final String text;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height * 0.45;
    return Container(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      color: Colors.black,
      child:  Center(
        child: Column(
          children: [
            SizedBox(
              height: height,
              width: double.infinity,
              child: Image.asset(image),
            ), 
            
            Padding(
              padding: const EdgeInsets.all(12),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(text, textAlign: TextAlign.left, 
                style: const TextStyle(fontSize: 26, 
                fontWeight: FontWeight.bold, 
                fontFamily: AutofillHints.jobTitle, color: Colors.white),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  description, textAlign: TextAlign.left, 
                  style: const TextStyle(fontSize: 20, 
                  fontWeight: FontWeight.w400, color: Colors.white, fontFamily: AutofillHints.jobTitle),
                ),
              ),
            )
          ],
        ),
      )
    );
  }
}