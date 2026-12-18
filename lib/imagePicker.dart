// ignore_for_file: non_constant_identifier_names

import 'dart:convert';
import 'dart:io';

import 'package:echo_vision_version1/pages/functionPages/chat.dart';
import 'package:echo_vision_version1/pages/functionPages/chat2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:echo_vision_version1/config/server.dart';


class ImageGen extends StatefulWidget {
  const ImageGen({super.key});

  @override
  State<ImageGen> createState() => _ImageGenState();
}

class _ImageGenState extends State<ImageGen> {
  String action ="Upload";
  String? message = "";
  File?  pickedFile;
  bool isVisible = true;
  String? imageID;
  bool isButtonVisible = true;
  
  Future getImage()async{
    final PickedFile = await ImagePicker().pickImage(source: ImageSource.camera);
    pickedFile = File(PickedFile!.path);
    setState(() {    
      isVisible = false;
      isButtonVisible = false;
      action = "Loading...";
    });
    await uploadImage();

       if (message != null){
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => Chat2(
                        chatImage: pickedFile, 
                        description: message,
                        imageId: imageID,),)
         );
                }
  }
  Future getImage2() async{
    final PickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    pickedFile = File(PickedFile!.path);
    setState(() {
       isVisible = false;
       isButtonVisible = false;
      action = "Loading...";
    });
     await uploadImage();

       if (message != null){
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => Chat2(
                        chatImage: pickedFile, 
                        description: message,
                        imageId: imageID,)
                        ,)
         );
                }
  }

  

  Future getVideo() async{
    final PickedFile = await ImagePicker().pickVideo(source: ImageSource.camera);
    pickedFile = File(PickedFile!.path);
    print(pickedFile);
    setState(() {
       isVisible = false;
       isButtonVisible = false;
      action = "Loading...";
    });

    await uploadImage();

    // if (message != null){
    //               Navigator.of(context).push(
    //                 MaterialPageRoute(
    //                   builder: (context) => Chat2(
    //                     chatImage: pickedFile, 
    //                     description: message,
    //                     imageId: imageID,)
    //                     ,)
    //      );
    //             }
  }

 uploadImage() async{
    final request = http.MultipartRequest("POST", Uri.parse('$serverUrl/upload'));
    final header = {"Content-type": "multipart/form-data"};

    //  request.files.add(
    //   http.MultipartFile('image', 
    //   pickedFile!.readAsBytes().asStream(), 
    //   pickedFile!.lengthSync(),
    //   filename: pickedFile!.path.split("/").last)
    // );

    if (pickedFile!.path.endsWith(".jpg") ||
        pickedFile!.path.endsWith(".png") ||
        pickedFile!.path.endsWith(".jpeg")||
        pickedFile!.path.endsWith(".gif")
        ){
      request.files.add(
      http.MultipartFile('image', 
      pickedFile!.readAsBytes().asStream(), 
       pickedFile!.lengthSync(),
      filename: pickedFile!.path.split("/").last)
    );
        } 
    else if (pickedFile!.path.endsWith(".mp4")|| pickedFile!.path.endsWith(".mov")){
          request.files.add(
      http.MultipartFile(
        'video',
        pickedFile!.readAsBytes().asStream(),
         pickedFile!.lengthSync(),
        filename: pickedFile!.path.split("/").last,
      ),
    );
        }
    

    request.headers.addAll(header);
    final response = await request.send();

    http.Response res = await http.Response.fromStream(response);
    final resJson = jsonDecode(res.body);
    if (response.statusCode == 200) {
    setState(() {
      message = resJson['Description'];
      imageID = resJson["file_id"];
    });
  } 

  void listen() async {
    stt.SpeechToText speech = stt.SpeechToText();

    bool available = await speech.initialize(
      onStatus: (val) => print('onStatus: $val'),
      onError: (val) => print('onError: $val'),
    );
    if (available) {
      speech.listen(
        onResult: (val) {
          if (val.recognizedWords == "hey, please capture image") {
            getImage2();
          }
        },
      );
    }
  }

  @override
  void initState() {
    super.initState();
    listen();
  }

  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Image Picker'),
          backgroundColor: Colors.blue,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              pickedFile == null ?
               const Text("PICK FROM GALLERY", style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
               ),)
              : Image.file(pickedFile!), 
              const SizedBox(height: 15),
            action == "Loading..." ? const Column(
                children: <Widget>[
                  CircularProgressIndicator(),
                  Text("Processing", style: TextStyle(fontSize: 20, color: Colors.blue)),
                ],
              ) : Container(),
              Visibility(visible: isVisible,child: TextButton(onPressed:(){getImage2();}, child: const Icon(Icons.upload_file, size: 80,),)),
            ],
          ),
          
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: Visibility(
          visible: isVisible,
          child: SizedBox(
            height: 70,
            width: 90,
            child: FloatingActionButton(onPressed: (){
              showDialog(context: context, 
              builder: (context){
                return  AlertDialog(
                  title: const Text("Choose your action"),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ListTile(
                        title: const Text("Capture Image"),
                        onTap: (){
                          Navigator.pop(context);
                          getImage();
                        },
                      ), 
                      ListTile(
                        title: const Text("Capture Video"),
                        onTap: (){
                          Navigator.pop(context);
                          getVideo();
                        },
                      )
                    ],
                  ),
                );
              });
              
            },
            child:  const Icon(Icons.camera_alt_outlined, size: 40,), ),
          ),
        ),
      ),
    );
  }
}


