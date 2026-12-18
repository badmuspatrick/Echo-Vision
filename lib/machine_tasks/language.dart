import 'package:flutter_tts/flutter_tts.dart';

class Language {
  FlutterTts ftts = FlutterTts();
  String text = "";
  
  Language(this.text);
void speak(){
    ftts = FlutterTts();
    ftts.setLanguage("en-US");
    ftts.setSpeechRate(0.4);
    ftts.setVolume(1);
    ftts.setPitch(0.4);
     //ftts.setVoice({"name": "Karen", "locale": "en-AU"});

    ftts.speak(text).then((result) {
      if (result == 1) {
        // speaking
      } else {
        // not speaking
      }
    });
}
}