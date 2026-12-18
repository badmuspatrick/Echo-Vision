import 'dart:io';
import 'package:camera/camera.dart';
import 'package:echo_vision_version1/config/app_route.dart';
import 'package:echo_vision_version1/pages/functionPages/chat.dart';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';

class Camera extends StatefulWidget {
  const Camera({super.key});


  @override
  State<Camera> createState() => _CameraState();
}

class _CameraState extends State<Camera> {
  late List<CameraDescription> cameras;
  late CameraController cameraController;
    int direction = 0;
    File? _imageFile; 

  @override
  void initState() {
    startCamera(direction);
    super.initState();
  }

  void startCamera(int direction) async{
    cameras = await availableCameras();
    // setting the camera controller
    cameraController = CameraController(
      cameras[0], ResolutionPreset.high, 
      enableAudio: false);
      
    await cameraController.initialize().then((value) {
      if(!mounted){
        return;
      }
      setState(() { // to set state
        
      });
    }).catchError((e){
      print(e);
    });
  }

  @override 
  void dispose(){
    cameraController.dispose();
    super.dispose();
  }
  @override
  @override
Widget build(BuildContext context) {
  return Scaffold(
    body: FutureBuilder(
      future: cameraController.initialize(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          return Stack(
            children: [
              CameraPreview(cameraController),
              GestureDetector(
                onTap: () {
                  setState(() {
                    direction = direction == 0 ? 1 : 0;
                    startCamera(direction);
                  });
                },
                child: button(Icons.flip_camera_ios_outlined, Alignment.bottomLeft),
              ),
              GestureDetector(
                onTap: () {
                  cameraController.takePicture().then((XFile? file) async {
                    if(mounted) {
                      if(file != null) {
                        final imageFile = File(file.path);
                                               
          setState(() {
            _imageFile = imageFile;
          });
          try{
         Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => ChatRoom(chatImage: imageFile,),)
         );
                    }
          catch (e){
            print("Failed to convert Image to Png");
          }
                  }
                  }
                });
                                 },
                child: _imageFile == null
      ? button(Icons.camera_alt_outlined, Alignment.bottomCenter)
      : Image.file(_imageFile!),
            ),
          ],
        );
      } else {
        return const Center(child: CircularProgressIndicator());
      }
    },
  ),
  );
}

  Widget button(IconData icon, Alignment alignment) {
    return Align(
      alignment: alignment,
      child: Container(
        margin: const EdgeInsets.only(
          left: 20,
          bottom: 20,
        ),
        height: 100,
        width: 100,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              offset: Offset(2, 2),
              blurRadius: 10,
            ),
          ],
        ),
        child: Center(
          child: Icon(
            icon,
            color: Colors.lightBlue,
          ),
        ),
      ),
    );
  }
}






// Future<Image> xFileToPng(XFile xFile) async {
//   final bytes = await xFile.readAsBytes(); 
//   final image = img.decodeImage(bytes);
//   if (image != null) {
//     final png = img.encodePng(image);
//     // Get the documents directory path
//     Directory appDocDir = await getApplicationDocumentsDirectory();
//     String appDocPath = appDocDir.path;
//     // Create a new file in the documents directory
//     File outputFile = File('$appDocPath/camera.png');
//     // Write the image data to the file
//      await outputFile.writeAsBytes(png);
//      final pngBytes = await outputFile.readAsBytes();
//     // Return an Image object
//     return Image.memory(pngBytes);
//   } else {
//     print('Failed to decode image');
//     throw Exception("Failed to decode image");
//   }

  
// }
