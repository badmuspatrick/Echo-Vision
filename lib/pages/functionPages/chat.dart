import 'dart:io';

import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:avatar_glow/avatar_glow.dart';
import 'package:echo_vision_version1/config/app_route.dart';
import 'package:echo_vision_version1/config/messages.dart';
import 'package:echo_vision_version1/machine_tasks/language.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:grouped_list/grouped_list.dart';
import 'package:intl/intl.dart';
import 'package:speech_to_text/speech_to_text.dart';




class ChatRoom extends StatefulWidget {
    ChatRoom({super.key, this.chatImage, this.description});

   final File? chatImage;
   String? description;

  @override
  State<ChatRoom> createState() => _ChatRoomState();
}

class _ChatRoomState extends State<ChatRoom> {
 var isListening = false;
 var messageText = "";
  List <Message> messages = <Message>[];
 //speech to text instance creation
 SpeechToText speechToText = SpeechToText();
 
  

 @override
 void initState(){
  super.initState();
    if (widget.chatImage != null) {
      //uploadImage();
      // Add description message to the list
      setState(() {
        messages.insert(0, Message(isSentByMe: false, 
        date: DateTime.now(), text: widget.description));
        Language t = Language(widget.description as String);
        t.speak();
      });
    }
 }
  void setMessages(List<Message> newMessages) {
  setState(() {
    messages = newMessages;
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: (){
         Navigator.pushNamed(context, AppRoute.home);
        },),
        title: const Align(alignment:Alignment.center,
        child:  Text("AI Pat"),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 0.5,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    floatingActionButton: AvatarGlow(
      //duration: const Duration(seconds: 4),
      glowCount: 2,
      startDelay: const Duration(seconds: 4),
      glowColor: Colors.black,
      animate: isListening,
      repeat: true,
      child: GestureDetector(
        onTapDown: (details) async{
          if(!isListening){
            var available = await speechToText.initialize();
            if(available){
              setState(() {
                isListening = true;
                speechToText.listen(
                  onResult: (result) {
                    setState(() {
                      messageText = result.recognizedWords;
                    });
                  },
                );
              });
            }
          }
        },
       onTapUp: (details) {
  setState(() {
    isListening = false;
  });
  speechToText.stop();
  if (messageText.isNotEmpty) {
    setMessages([...messages, Message(text: messageText, date: DateTime.now(), isSentByMe: true)]);
    print(messageText);
    messageText = "";
  }
  else{
    setMessages([...messages, Message(date: DateTime.now(), isSentByMe: true, text: "This is empty but checking.")]);
  }
},
        child:  CircleAvatar(
          backgroundColor: Colors.black,
          radius: 35,
          child: Icon(isListening? Icons.mic : Icons.mic_none, color: Colors.white,)),
      ),
    ),
      body: Column(
        
        children: [
           SizedBox(
          height: 200, 
          width: double.infinity,// set the height of the container
          child: Align(
            alignment: Alignment.centerLeft,
            child: widget.chatImage  != null ?
            Image(
            image: FileImage(widget.chatImage!), 
            width: double.infinity, 
            height: 200
          ):
          Container(),
          ),
        ),
          Expanded(child: GroupedListView<Message, DateTime>(
            padding: const EdgeInsets.all(8),
            reverse: true,
            order: GroupedListOrder.DESC,
            useStickyGroupSeparators: true,
            floatingHeader: true,
            elements: messages,
            groupBy: (message) => DateTime(
              message.date.year,
              message.date.month, 
              message.date.day,
            ),
            groupHeaderBuilder: (Message message) =>  SizedBox(
              height: 40, 
              child: Center(
                child: Card(color: Colors.lightBlue,
                child: Padding(padding: const EdgeInsets.all(8),
                
                child: Text(DateFormat.yMMMd().format(message.date),
                ),
                ),
                ),
              ),
            ),
            itemBuilder: (context, Message message) => Align(alignment: message.isSentByMe
                ? Alignment.centerRight
                : Alignment.centerLeft,
              child: Card(
                elevation: 8,
                child: Padding(padding: const EdgeInsets.only(left: 12,right: 15, top: 20, bottom: 20),
                 child: Text(message.text as String,  style:const TextStyle(
                  fontSize: 20, color: Colors.black,
                 ),),)
              ),
            ),
          ),
          ),
        ],
      ),
    );
  }

  // The method to upload the image file to the server.
//   Future<void> uploadImage() async {
//   // Ensure widget.chatImage is not null and has a property 'image'
  
//   if (widget.chatImage != null ) {
//      final imagePath = (widget.chatImage!.path);
//     final request = http.MultipartRequest('POST', Uri.parse('$serverUrl/upload'));
//     request.files.add(await http.MultipartFile.fromPath('image', imagePath));
//     print("I am here 2");
//     final response = await request.send();
//     print("this is the response from api: ");
//     print(response.statusCode);
//     final responseStream = await response.stream.bytesToString();
//     final responseData = jsonDecode(responseStream);
//     if (response.statusCode == 200) {
//       // Handle successful response
//       print('Image uploaded successfully');
//     } else {
//       // Handle error response
//       print('Error uploading image: ${responseData['message']}');
//     }
//   } else {
//     print('Invalid image path');
//   }
// }

  
}
