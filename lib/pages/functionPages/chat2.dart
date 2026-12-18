import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:echo_vision_version1/config/app_route.dart';
import 'package:echo_vision_version1/machine_tasks/language.dart';
import 'package:echo_vision_version1/pages/functionPages/info.dart';
import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:echo_vision_version1/config/server.dart';

class Chat2 extends StatefulWidget {
    const Chat2({super.key, this.chatImage, this.description, this.imageId});
  final File? chatImage;
   final String? description;
   final String? imageId;
   

  @override
  State<Chat2> createState() => _Chat2State();
}

class _Chat2State extends State<Chat2> {
    final SpeechToText _speech = SpeechToText();
    var isListening = false;
    bool _speechEnabled = false;
    String ?_wordsSpoken;
     double _confidenceLevel = 0; 
    final TextEditingController _textEditingController = TextEditingController();
       List<Info> _infoList = [];
       final ScrollController _scrollController = ScrollController();
       Info? another;
        List<String> _spokenWordsList = [];

    

    @override
void initState() {
  super.initState();
  initSpeech();
  _textEditingController.addListener(() {
    setState(() {});
  });
  _infoList = [Info(isSentByMe: false, text: widget.description,)];
  if((widget.description?.isEmpty) ?? true){
    Language t = Language("Hello, please you need to upload a picture first");
    t.speak();
  }
  else{
Language t = Language(widget.description!);
        t.speak();
        // t = Language("What else would you like to know about the image, I can read texts from images, solve calculations based on image, and answer specific questions regarding that image as well. I do a lot.");
        // t.speak();
  }
  
}
void _startListening()async{
    await _speech.listen(onResult: _onSpeechResult);
    setState(() {
      _confidenceLevel = 0;
      _wordsSpoken = "";
    });
  }

  void _onSpeechResult(result){
    // final newWords = result.recognizedWords;
    // another = Info(isSentByMe: true, text: newWords);
    
  
  setState(() { 
     _confidenceLevel = result.confidence;
     _wordsSpoken = "${result.recognizedWords}";
     });
  }


void initSpeech()async{
    _speechEnabled =await  _speech.initialize();
    setState(() {    
    });
  }

void _stopListening()async {
    await _speech.stop();
    if(_wordsSpoken!.isEmpty){
    Language t = Language("Please repeat what you said, I couldn't understand");
    t.speak();
  }
  else{
    another = Info(isSentByMe: true, text: _wordsSpoken,);
    _infoList.add(another!);
    _responseFromAPi();
           _scrollController.animateTo(
  _scrollController.position.maxScrollExtent,
  duration: const Duration(milliseconds: 200),
  curve: Curves.easeOut,
           );
  }
setState(() {
  
//   else{
//     // _infoList.add(Info(isSentByMe: true, text: _spokenWordsList.join(" ")));
     
//       _responseFromAPi();
//       _spokenWordsList.clear();
//       another = null;

// );

});
  
    
  }

  void _responseFromAPi()async {
    if (_wordsSpoken != null && widget.imageId != null) {
    // Construct the URL with the image ID and query parameter
    final uri = Uri.parse('$serverUrl/image_info/${widget.imageId}')
        .replace(queryParameters: {'query': _wordsSpoken});

    // Make a GET request to the API
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      var resJson = jsonDecode(response.body);
      // Assuming 'description' is the key for the response you are interested in
      String responseDescription = resJson['description'] ?? "No description provided.";
      
      // Update your state or handle the response data
      _infoList.add(Info(isSentByMe: false, text: responseDescription));
        Language m = Language(responseDescription);
        m.speak();
      setState(() { 
      });
    } else {
      Language m = Language("Unable to process request, please try again later.");
      m.speak();
    }
  }
  }


  @override
  Widget build(BuildContext context) {   
    return Scaffold(     
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: Padding(padding: const EdgeInsets.only(top: 5),
        child: AppBar(
          leadingWidth: 30,
          leading:  BackButton(onPressed: (){
            Navigator.pushNamed(context, AppRoute.home);
          },
          ),
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 1.0,
          title: Row(children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(30),
              child: Image.asset(
                "Assets/images/avatar.jpg",
                height: 45, 
                width: 45
              ),
            ), 
            const Padding(
              padding: EdgeInsets.only(left: 20), 
            child: Text("PAT AI", style: TextStyle(color: Colors.black)),)
          ],),
        ),
        ),
      ),
      body: Column(
        children: [SizedBox(
                height: 200,  
                width: double.infinity,
                child: widget.chatImage != null ?
                Image(
                image: FileImage(widget.chatImage!), 
                width: double.infinity, 
                height: 200
              ):
               Container()),
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              itemCount: _infoList.length,
              itemBuilder: (context, index) {
                return _infoList[index];
              },     
            ),
          ),
        ],
      ),
       floatingActionButton:  Align(
        alignment: Alignment.bottomCenter,
        child: SizedBox(
          height: 70,
          width: 100,
          child: FloatingActionButton(onPressed: _speech.isListening ?_stopListening : _startListening, tooltip: "Listen", 
          foregroundColor: Colors.white, backgroundColor: Colors.red,
          child: Icon(_speech.isListening ? Icons.mic : Icons.mic_none),
              
                 ),
        ),
    ));
  }
}







