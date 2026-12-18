
import 'package:camera/camera.dart';

class Message {
  final String? text;
  final DateTime date;
  final bool isSentByMe;
  final XFile? image;

  const Message( {required this.isSentByMe, this.image,this.text, required this.date});
}