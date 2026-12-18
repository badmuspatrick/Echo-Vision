// import 'package:camera/camera.dart';
// import 'package:flutter/material.dart';

// class CameraWidget extends StatefulWidget {
//   @override
//   _CameraWidgetState createState() => _CameraWidgetState();
// }

// class _CameraWidgetState extends State<CameraWidget> {
//   late List<CameraDescription> cameras;
//   late CameraController controller;
//   String? videoFilePath; // Declare a variable to hold the video file path

//   @override
//   void initState() {
//     super.initState();
//     initCamera();
//   }

//   Future<void> initCamera() async {
//     cameras = await availableCameras();
//     controller = CameraController(cameras[0], ResolutionPreset.medium);
//     controller.initialize().then((_) {
//       if (!mounted) {
//         return;
//       }
//       setState(() {});
//     });
//   }

//   Future<void> startRecording() async {
//     if (controller.value.isInitialized) {
//       final XFile videoFile = await controller.stopVideoRecording();
//       videoFilePath = videoFile.path; // Store the video file path
//       print('Recording started. Video file path: $videoFilePath');
//     }
//   }

//   Future<void> stopRecording() async {
//     if (controller.value.isRecordingVideo) {
//       await controller.stopVideoRecording();
//       print('Recording stopped.');
//       // You can handle the saved video file using videoFilePath here.
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (!controller.value.isInitialized) {
//       return const Center(child: CircularProgressIndicator());
//     }
//     return Stack(
//       children: <Widget>[
//         Positioned.fill(
//           child: AspectRatio(
//             aspectRatio: controller.value.aspectRatio,
//             child: CameraPreview(controller),
//           ),
//         ),
//         Positioned(
//           bottom: 20,
//           left: 0,
//           right: 0,
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: <Widget>[
//               FloatingActionButton(
//                 child: Icon(Icons.videocam),
//                 onPressed: startRecording,
//               ),
//               SizedBox(width: 10),
//               FloatingActionButton(
//                 child: Icon(Icons.stop),
//                 onPressed: stopRecording,
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }


// this is the previous code 


// import 'dart:convert';
// import 'dart:io';

// import 'package:echo_vision_version1/pages/functionPages/chat.dart';
// import 'package:echo_vision_version1/pages/functionPages/chat2.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:http/http.dart' as http;
// import 'package:speech_to_text/speech_to_text.dart' as stt;


// class ImageGen extends StatefulWidget {
//   const ImageGen({super.key});

//   @override
//   State<ImageGen> createState() => _ImageGenState();
// }

// class _ImageGenState extends State<ImageGen> {
//   String action ="Upload";
//   String? message = "";
//   File?  pickedFile;
//   bool isVisible = true;
//   String? imageID;
//   bool isButtonVisible = true;
  
//   Future getImage()async{
//     final PickedFile = await ImagePicker().pickImage(source: ImageSource.camera);
//     pickedFile = File(PickedFile!.path);
//     setState(() {    
//       isVisible = false;
//       isButtonVisible = false;
//       action = "Loading...";
//     });
//     await uploadImage();

//        if (message != null){
//                   Navigator.of(context).push(
//                     MaterialPageRoute(
//                       builder: (context) => Chat2(
//                         chatImage: pickedFile, 
//                         description: message,
//                         imageId: imageID,),)
//          );
//                 }
//   }
//   Future getImage2() async{
//     final PickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
//     pickedFile = File(PickedFile!.path);
//     setState(() {
//        isVisible = false;
//        isButtonVisible = false;
//       action = "Loading...";
//     });
//      await uploadImage();

//        if (message != null){
//                   Navigator.of(context).push(
//                     MaterialPageRoute(
//                       builder: (context) => Chat2(
//                         chatImage: pickedFile, 
//                         description: message,
//                         imageId: imageID,)
//                         ,)
//          );
//                 }
//   }

  

//   Future getVideo() async{
//     final PickedFile = await ImagePicker().pickVideo(source: ImageSource.camera);
//     pickedFile = File(PickedFile!.path);
//     print(pickedFile);
//     setState(() {
//        isVisible = false;
//        isButtonVisible = false;
//       action = "Loading...";
//     });

//     await uploadImage();

//     // if (message != null){
//     //               Navigator.of(context).push(
//     //                 MaterialPageRoute(
//     //                   builder: (context) => Chat2(
//     //                     chatImage: pickedFile, 
//     //                     description: message,
//     //                     imageId: imageID,)
//     //                     ,)
//     //      );
//     //             }
//   }

//  uploadImage() async{
//     final request = http.MultipartRequest("POST", Uri.parse('$serverUrl/upload'));
//     final header = {"Content-type": "multipart/form-data"};

//     //  request.files.add(
//     //   http.MultipartFile('image', 
//     //   pickedFile!.readAsBytes().asStream(), 
//     //   pickedFile!.lengthSync(),
//     //   filename: pickedFile!.path.split("/").last)
//     // );

//     if (pickedFile!.path.endsWith(".jpg") ||
//         pickedFile!.path.endsWith(".png") ||
//         pickedFile!.path.endsWith(".jpeg")||
//         pickedFile!.path.endsWith(".gif") ||
//         pickedFile!.path.endsWith(".webm")){
//       request.files.add(
//       http.MultipartFile('image', 
//       pickedFile!.readAsBytes().asStream(), 
//        pickedFile!.lengthSync(),
//       filename: pickedFile!.path.split("/").last)
//     );
//         } 
//     else if (pickedFile!.path.endsWith(".mp4")|| pickedFile!.path.endsWith(".mov")){
//           request.files.add(
//       http.MultipartFile(
//         'video',
//         pickedFile!.readAsBytes().asStream(),
//          pickedFile!.lengthSync(),
//         filename: pickedFile!.path.split("/").last,
//       ),
//     );
//         }
    

//     request.headers.addAll(header);
//     final response = await request.send();

//     http.Response res = await http.Response.fromStream(response);
//     final resJson = jsonDecode(res.body);
//     if (response.statusCode == 200) {
//     setState(() {
//       message = resJson['Description'];
//       imageID = resJson["file_id"];
//     });
//   } 

//   void listen() async {
//     stt.SpeechToText speech = stt.SpeechToText();

//     bool available = await speech.initialize(
//       onStatus: (val) => print('onStatus: $val'),
//       onError: (val) => print('onError: $val'),
//     );
//     if (available) {
//       speech.listen(
//         onResult: (val) {
//           if (val.recognizedWords == "hey, please capture image") {
//             getImage2();
//           }
//         },
//       );
//     }
//   }

//   @override
//   void initState() {
//     super.initState();
//     listen();
//   }

//   }
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(
//           title: const Text('Image Picker'),
//           backgroundColor: Colors.blue,
//         ),
//         body: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: <Widget>[
//               pickedFile == null ?
//                const Text("PICK FROM GALLERY", style: TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold,
//                ),)
//               : Image.file(pickedFile!), 
//               const SizedBox(height: 15),
//             action == "Loading..." ? const Column(
//                 children: <Widget>[
//                   CircularProgressIndicator(),
//                   Text("Processing", style: TextStyle(fontSize: 20, color: Colors.blue)),
//                 ],
//               ) : Container(),
//               Visibility(visible: isVisible,child: TextButton(onPressed:(){getImage2();}, child: const Icon(Icons.upload_file, size: 80,),)),
//             ],
//           ),
          
//         ),
//         floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
//         floatingActionButton: Visibility(
//           visible: isVisible,
//           child: SizedBox(
//             height: 70,
//             width: 90,
//             child: FloatingActionButton(onPressed: (){
//               showDialog(context: context, 
//               builder: (context){
//                 return  AlertDialog(
//                   title: const Text("Choose your action"),
//                   content: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       ListTile(
//                         title: const Text("Capture Image"),
//                         onTap: (){
//                           Navigator.pop(context);
//                           getImage();
//                         },
//                       ), 
//                       ListTile(
//                         title: const Text("Capture Video"),
//                         onTap: (){
//                           Navigator.pop(context);
//                           getVideo();
//                         },
//                       )
//                     ],
//                   ),
//                 );
//               });
              
//             },
//             child:  const Icon(Icons.camera_alt_outlined, size: 40,), ),
//           ),
//         ),
//       ),
//     );
//   }
// }



// // Copyright 2013 The Flutter Authors. All rights reserved.
// // Use of this source code is governed by a BSD-style license that can be
// // found in the LICENSE file.

// // ignore_for_file: public_member_api_docs

// import 'dart:async';
// import 'dart:io';

// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:mime/mime.dart';
// import 'package:video_player/video_player.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       title: 'Image Picker Demo',
//       home: MyHomePage(title: 'Image Picker Example'),
//     );
//   }
// }

// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key, this.title});

//   final String? title;

//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }

// class _MyHomePageState extends State<MyHomePage> {
//   List<XFile>? _mediaFileList;

//   void _setImageFileListFromFile(XFile? value) {
//     _mediaFileList = value == null ? null : <XFile>[value];
//   }

//   dynamic _pickImageError;
//   bool isVideo = false;

//   VideoPlayerController? _controller;
//   VideoPlayerController? _toBeDisposed;
//   String? _retrieveDataError;

//   final ImagePicker _picker = ImagePicker();
//   final TextEditingController maxWidthController = TextEditingController();
//   final TextEditingController maxHeightController = TextEditingController();
//   final TextEditingController qualityController = TextEditingController();
//   final TextEditingController limitController = TextEditingController();

//   Future<void> _playVideo(XFile? file) async {
//     if (file != null && mounted) {
//       await _disposeVideoController();
//       late VideoPlayerController controller;
//       if (kIsWeb) {
//         controller = VideoPlayerController.networkUrl(Uri.parse(file.path));
//       } else {
//         controller = VideoPlayerController.file(File(file.path));
//       }
//       _controller = controller;
//       // In web, most browsers won't honor a programmatic call to .play
//       // if the video has a sound track (and is not muted).
//       // Mute the video so it auto-plays in web!
//       // This is not needed if the call to .play is the result of user
//       // interaction (clicking on a "play" button, for example).
//       const double volume = kIsWeb ? 0.0 : 1.0;
//       await controller.setVolume(volume);
//       await controller.initialize();
//       await controller.setLooping(true);
//       await controller.play();
//       setState(() {});
//     }
//   }

//   Future<void> _onImageButtonPressed(
//     ImageSource source, {
//     required BuildContext context,
//     bool isMultiImage = false,
//     bool isMedia = false,
//   }) async {
//     if (_controller != null) {
//       await _controller!.setVolume(0.0);
//     }
//     if (context.mounted) {
//       if (isVideo) {
//         final XFile? file = await _picker.pickVideo(
//             source: source, maxDuration: const Duration(seconds: 10));
//         await _playVideo(file);
//       } else if (isMultiImage) {
//         await _displayPickImageDialog(context, true, (double? maxWidth,
//             double? maxHeight, int? quality, int? limit) async {
//           try {
//             final List<XFile> pickedFileList = isMedia
//                 ? await _picker.pickMultipleMedia(
//                     maxWidth: maxWidth,
//                     maxHeight: maxHeight,
//                     imageQuality: quality,
                    
//                   )
//                 : await _picker.pickMultiImage(
//                     maxWidth: maxWidth,
//                     maxHeight: maxHeight,
//                     imageQuality: quality,
                    
//                   );
//             setState(() {
//               _mediaFileList = pickedFileList;
//             });
//           } catch (e) {
//             setState(() {
//               _pickImageError = e;
//             });
//           }
//         });
//       } else if (isMedia) {
//         await _displayPickImageDialog(context, false, (double? maxWidth,
//             double? maxHeight, int? quality, int? limit) async {
//           try {
//             final List<XFile> pickedFileList = <XFile>[];
//             final XFile? media = await _picker.pickMedia(
//               maxWidth: maxWidth,
//               maxHeight: maxHeight,
//               imageQuality: quality,
//             );
//             if (media != null) {
//               pickedFileList.add(media);
//               setState(() {
//                 _mediaFileList = pickedFileList;
//               });
//             }
//           } catch (e) {
//             setState(() {
//               _pickImageError = e;
//             });
//           }
//         });
//       } else {
//         await _displayPickImageDialog(context, false, (double? maxWidth,
//             double? maxHeight, int? quality, int? limit) async {
//           try {
//             final XFile? pickedFile = await _picker.pickImage(
//               source: source,
//               maxWidth: maxWidth,
//               maxHeight: maxHeight,
//               imageQuality: quality,
//             );
//             setState(() {
//               _setImageFileListFromFile(pickedFile);
//             });
//           } catch (e) {
//             setState(() {
//               _pickImageError = e;
//             });
//           }
//         });
//       }
//     }
//   }

//   @override
//   void deactivate() {
//     if (_controller != null) {
//       _controller!.setVolume(0.0);
//       _controller!.pause();
//     }
//     super.deactivate();
//   }

//   @override
//   void dispose() {
//     _disposeVideoController();
//     maxWidthController.dispose();
//     maxHeightController.dispose();
//     qualityController.dispose();
//     super.dispose();
//   }

//   Future<void> _disposeVideoController() async {
//     if (_toBeDisposed != null) {
//       await _toBeDisposed!.dispose();
//     }
//     _toBeDisposed = _controller;
//     _controller = null;
//   }

//   Widget _previewVideo() {
//     final Text? retrieveError = _getRetrieveErrorWidget();
//     if (retrieveError != null) {
//       return retrieveError;
//     }
//     if (_controller == null) {
//       return const Text(
//         'You have not yet picked a video',
//         textAlign: TextAlign.center,
//       );
//     }
//     return Padding(
//       padding: const EdgeInsets.all(10.0),
//       child: AspectRatioVideo(_controller),
//     );
//   }

//   Widget _previewImages() {
//     final Text? retrieveError = _getRetrieveErrorWidget();
//     if (retrieveError != null) {
//       return retrieveError;
//     }
//     if (_mediaFileList != null) {
//       return Semantics(
//         label: 'image_picker_example_picked_images',
//         child: ListView.builder(
//           key: UniqueKey(),
//           itemBuilder: (BuildContext context, int index) {
//             final String? mime = lookupMimeType(_mediaFileList![index].path);

//             // Why network for web?
//             // See https://pub.dev/packages/image_picker_for_web#limitations-on-the-web-platform
//             return Semantics(
//               label: 'image_picker_example_picked_image',
//               child: kIsWeb
//                   ? Image.network(_mediaFileList![index].path)
//                   : (mime == null || mime.startsWith('image/')
//                       ? Image.file(
//                           File(_mediaFileList![index].path),
//                           errorBuilder: (BuildContext context, Object error,
//                               StackTrace? stackTrace) {
//                             return const Center(
//                                 child:
//                                     Text('This image type is not supported'));
//                           },
//                         )
//                       : _buildInlineVideoPlayer(index)),
//             );
//           },
//           itemCount: _mediaFileList!.length,
//         ),
//       );
//     } else if (_pickImageError != null) {
//       return Text(
//         'Pick image error: $_pickImageError',
//         textAlign: TextAlign.center,
//       );
//     } else {
//       return const Text(
//         'You have not yet picked an image.',
//         textAlign: TextAlign.center,
//       );
//     }
//   }

//   Widget _buildInlineVideoPlayer(int index) {
//     final VideoPlayerController controller =
//         VideoPlayerController.file(File(_mediaFileList![index].path));
//     const double volume = kIsWeb ? 0.0 : 1.0;
//     controller.setVolume(volume);
//     controller.initialize();
//     controller.setLooping(true);
//     controller.play();
//     return Center(child: AspectRatioVideo(controller));
//   }

//   Widget _handlePreview() {
//     if (isVideo) {
//       return _previewVideo();
//     } else {
//       return _previewImages();
//     }
//   }

//   Future<void> retrieveLostData() async {
//     final LostDataResponse response = await _picker.retrieveLostData();
//     if (response.isEmpty) {
//       return;
//     }
//     if (response.file != null) {
//       if (response.type == RetrieveType.video) {
//         isVideo = true;
//         await _playVideo(response.file);
//       } else {
//         isVideo = false;
//         setState(() {
//           if (response.files == null) {
//             _setImageFileListFromFile(response.file);
//           } else {
//             _mediaFileList = response.files;
//           }
//         });
//       }
//     } else {
//       _retrieveDataError = response.exception!.code;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(widget.title!),
//       ),
//       body: Center(
//         child: !kIsWeb && defaultTargetPlatform == TargetPlatform.android
//             ? FutureBuilder<void>(
//                 future: retrieveLostData(),
//                 builder: (BuildContext context, AsyncSnapshot<void> snapshot) {
//                   switch (snapshot.connectionState) {
//                     case ConnectionState.none:
//                     case ConnectionState.waiting:
//                       return const Text(
//                         'You have not yet picked an image.',
//                         textAlign: TextAlign.center,
//                       );
//                     case ConnectionState.done:
//                       return _handlePreview();
//                     case ConnectionState.active:
//                       if (snapshot.hasError) {
//                         return Text(
//                           'Pick image/video error: ${snapshot.error}}',
//                           textAlign: TextAlign.center,
//                         );
//                       } else {
//                         return const Text(
//                           'You have not yet picked an image.',
//                           textAlign: TextAlign.center,
//                         );
//                       }
//                   }
//                 },
//               )
//             : _handlePreview(),
//       ),
//       floatingActionButton: Column(
//         mainAxisAlignment: MainAxisAlignment.end,
//         children: <Widget>[
//           Semantics(
//             label: 'image_picker_example_from_gallery',
//             child: FloatingActionButton(
//               onPressed: () {
//                 isVideo = false;
//                 _onImageButtonPressed(ImageSource.gallery, context: context);
//               },
//               heroTag: 'image0',
//               tooltip: 'Pick Image from gallery',
//               child: const Icon(Icons.photo),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.only(top: 16.0),
//             child: FloatingActionButton(
//               onPressed: () {
//                 isVideo = false;
//                 _onImageButtonPressed(
//                   ImageSource.gallery,
//                   context: context,
//                   isMultiImage: true,
//                   isMedia: true,
//                 );
//               },
//               heroTag: 'multipleMedia',
//               tooltip: 'Pick Multiple Media from gallery',
//               child: const Icon(Icons.photo_library),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.only(top: 16.0),
//             child: FloatingActionButton(
//               onPressed: () {
//                 isVideo = false;
//                 _onImageButtonPressed(
//                   ImageSource.gallery,
//                   context: context,
//                   isMedia: true,
//                 );
//               },
//               heroTag: 'media',
//               tooltip: 'Pick Single Media from gallery',
//               child: const Icon(Icons.photo_library),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.only(top: 16.0),
//             child: FloatingActionButton(
//               onPressed: () {
//                 isVideo = false;
//                 _onImageButtonPressed(
//                   ImageSource.gallery,
//                   context: context,
//                   isMultiImage: true,
//                 );
//               },
//               heroTag: 'image1',
//               tooltip: 'Pick Multiple Image from gallery',
//               child: const Icon(Icons.photo_library),
//             ),
//           ),
//           if (_picker.supportsImageSource(ImageSource.camera))
//             Padding(
//               padding: const EdgeInsets.only(top: 16.0),
//               child: FloatingActionButton(
//                 onPressed: () {
//                   isVideo = false;
//                   _onImageButtonPressed(ImageSource.camera, context: context);
//                 },
//                 heroTag: 'image2',
//                 tooltip: 'Take a Photo',
//                 child: const Icon(Icons.camera_alt),
//               ),
//             ),
//           Padding(
//             padding: const EdgeInsets.only(top: 16.0),
//             child: FloatingActionButton(
//               backgroundColor: Colors.red,
//               onPressed: () {
//                 isVideo = true;
//                 _onImageButtonPressed(ImageSource.gallery, context: context);
//               },
//               heroTag: 'video0',
//               tooltip: 'Pick Video from gallery',
//               child: const Icon(Icons.video_library),
//             ),
//           ),
//           if (_picker.supportsImageSource(ImageSource.camera))
//             Padding(
//               padding: const EdgeInsets.only(top: 16.0),
//               child: FloatingActionButton(
//                 backgroundColor: Colors.red,
//                 onPressed: () {
//                   isVideo = true;
//                   _onImageButtonPressed(ImageSource.camera, context: context);
//                 },
//                 heroTag: 'video1',
//                 tooltip: 'Take a Video',
//                 child: const Icon(Icons.videocam),
//               ),
//             ),
//         ],
//       ),
//     );
//   }

//   Text? _getRetrieveErrorWidget() {
//     if (_retrieveDataError != null) {
//       final Text result = Text(_retrieveDataError!);
//       _retrieveDataError = null;
//       return result;
//     }
//     return null;
//   }

//   Future<void> _displayPickImageDialog(
//       BuildContext context, bool isMulti, OnPickImageCallback onPick) async {
//     return showDialog(
//         context: context,
//         builder: (BuildContext context) {
//           return AlertDialog(
//             title: const Text('Add optional parameters'),
//             content: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: <Widget>[
//                 TextField(
//                   controller: maxWidthController,
//                   keyboardType:
//                       const TextInputType.numberWithOptions(decimal: true),
//                   decoration: const InputDecoration(
//                       hintText: 'Enter maxWidth if desired'),
//                 ),
//                 TextField(
//                   controller: maxHeightController,
//                   keyboardType:
//                       const TextInputType.numberWithOptions(decimal: true),
//                   decoration: const InputDecoration(
//                       hintText: 'Enter maxHeight if desired'),
//                 ),
//                 TextField(
//                   controller: qualityController,
//                   keyboardType: TextInputType.number,
//                   decoration: const InputDecoration(
//                       hintText: 'Enter quality if desired'),
//                 ),
//                 if (isMulti)
//                   TextField(
//                     controller: limitController,
//                     keyboardType: TextInputType.number,
//                     decoration: const InputDecoration(
//                         hintText: 'Enter limit if desired'),
//                   ),
//               ],
//             ),
//             actions: <Widget>[
//               TextButton(
//                 child: const Text('CANCEL'),
//                 onPressed: () {
//                   Navigator.of(context).pop();
//                 },
//               ),
//               TextButton(
//                   child: const Text('PICK'),
//                   onPressed: () {
//                     final double? width = maxWidthController.text.isNotEmpty
//                         ? double.parse(maxWidthController.text)
//                         : null;
//                     final double? height = maxHeightController.text.isNotEmpty
//                         ? double.parse(maxHeightController.text)
//                         : null;
//                     final int? quality = qualityController.text.isNotEmpty
//                         ? int.parse(qualityController.text)
//                         : null;
//                     final int? limit = limitController.text.isNotEmpty
//                         ? int.parse(limitController.text)
//                         : null;
//                     onPick(width, height, quality, limit);
//                     Navigator.of(context).pop();
//                   }),
//             ],
//           );
//         });
//   }
// }

// typedef OnPickImageCallback = void Function(
//     double? maxWidth, double? maxHeight, int? quality, int? limit);

// class AspectRatioVideo extends StatefulWidget {
//   const AspectRatioVideo(this.controller, {super.key});

//   final VideoPlayerController? controller;

//   @override
//   AspectRatioVideoState createState() => AspectRatioVideoState();
// }

// class AspectRatioVideoState extends State<AspectRatioVideo> {
//   VideoPlayerController? get controller => widget.controller;
//   bool initialized = false;

//   void _onVideoControllerUpdate() {
//     if (!mounted) {
//       return;
//     }
//     if (initialized != controller!.value.isInitialized) {
//       initialized = controller!.value.isInitialized;
//       setState(() {});
//     }
//   }

//   @override
//   void initState() {
//     super.initState();
//     controller!.addListener(_onVideoControllerUpdate);
//   }

//   @override
//   void dispose() {
//     controller!.removeListener(_onVideoControllerUpdate);
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (initialized) {
//       return Center(
//         child: AspectRatio(
//           aspectRatio: controller!.value.aspectRatio,
//           child: VideoPlayer(controller!),
//         ),
//       );
//     } else {
//       return Container();
//     }
//   }
// }