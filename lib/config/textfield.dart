import 'package:flutter/material.dart';

class Textfield extends StatefulWidget {
  const Textfield({super.key});

  @override
  State<Textfield> createState() => _TextfieldState();
}

class _TextfieldState extends State<Textfield> {
    final TextEditingController _textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
            alignment: Alignment.bottomLeft,
            width: MediaQuery.of(context).size.width * 0.9,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(30),
            color: Colors.grey, ),
            child:  Align(
              alignment: Alignment.bottomRight,
              child: Padding(
                padding: const EdgeInsets.only(left: 12, right: 0),
                child: TextField(autocorrect: true, 
                controller: _textEditingController,
                decoration:  InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none
                ,              ),
                  contentPadding: EdgeInsets.all(12), 
                  hintText: 'Type your message here', 
                    labelStyle:const TextStyle(color: Colors.white),
                ),
                onSubmitted: (text){
                 
                  
                   
                  setState(() {
                   
                     _textEditingController.clear();
                  });
                },
                  
                ),
              ),
            ),
          );
  }
}