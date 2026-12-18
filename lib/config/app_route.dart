
import 'package:echo_vision_version1/home.dart';
import 'package:echo_vision_version1/imagePicker.dart';
import 'package:echo_vision_version1/pages/ConfigPage/guide_page.dart';
import 'package:echo_vision_version1/pages/functionPages/camera.dart';
import 'package:echo_vision_version1/pages/functionPages/chat.dart';
import 'package:echo_vision_version1/pages/functionPages/chat2.dart';
import 'package:echo_vision_version1/pages/functionPages/tutorial.dart';
//import 'package:echo_vision_version1/pages/functionPages/tutorial.dart';
import 'package:echo_vision_version1/pages/onboarding_screen.dart';

class AppRoute{

  static final pages =  {
        '/home': (context) => Home(),
        '/': (context) => OnboardingScreen(),
        '/main': (context) => ImageGen(),
        '/chat_room': (context) => ChatRoom(),
        '/learn': (context) => Learning(),
        '/chat2': (context) => Chat2(),

      };
      
  static const login = '/';
  static const home = '/home';
  static const main = '/main';
  static const chatRoom = '/chat_room';
  static const chat2 = '/chat2';
 // static const learn = '/learn';
}