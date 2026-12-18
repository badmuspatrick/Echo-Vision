import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart';

class Mic extends StatefulWidget {
  const Mic({super.key});

  @override
  State<Mic> createState() => _MicState();
}

class _MicState extends State<Mic> {

  final SpeechToText _speech = SpeechToText();

  bool _speechEnabled = false;
  String _wordsSpoken = "";
  double _confidenceLevel = 0; 
  String initial_word = "";

  @override
  void initState(){
    super.initState();
    initSpeech();
  }

  void initSpeech()async{
    _speechEnabled =await  _speech.initialize();
    setState(() {
      
    });
  }

  void _startListening()async{
    await _speech.listen(onResult: _onSpeechResult);
    setState(() {
      _confidenceLevel = 0;
    });
  }

  void _onSpeechResult(result){
    setState(() {
      _wordsSpoken = "${result.recognizedWords}";
      _confidenceLevel = result.confidence;
    });
  }

  void _stopListening()async {
    await _speech.stop();
    initial_word = _wordsSpoken;
    setState(() {
      
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Text("Speech Demo", style: TextStyle(color: Colors.white),
        ),
        ),
        body: Center(
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                child: Text(
                  _speech.isListening ? "listening..." : _speechEnabled ? "Tap the microphone to start listening..." : "Speech not available", 
                  style: const TextStyle(fontSize: 20),
                ),
              ), 
              Expanded(child: Container(
                padding: const EdgeInsets.all(16),
                child: Text(initial_word, style: const TextStyle(
                  fontSize: 20, 
                  fontWeight: FontWeight.w300
                )),
              ),
              ),
              if (_speech.isNotListening && _confidenceLevel > 0) Text(
                "confidence: ${(_confidenceLevel * 100).toStringAsFixed(1)}%", 
                style: const TextStyle(
                  fontSize: 30, 
                  fontWeight: FontWeight.w300,
                ),
              )
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(onPressed: _speech.isListening ? _stopListening : _startListening, 
        child: Icon(_speech.isListening ? Icons.mic_external_off : Icons.mic), foregroundColor: Colors.white, backgroundColor: Colors.red,),
    );
  }
}