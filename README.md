# EchoVision

EchoVision is a mobile app that describes the world through sound. Take or choose a photo or video, and EchoVision describes it out loud. You can then ask questions about it by voice, such as "what colour is the car?", and hear the answer.

I built it as my final-year university project.

## Features

- **Describe a photo or video:** capture one with the camera or pick one from the gallery.
- **Ask by voice:** tap the microphone and ask a follow-up question about the same picture.
- **Hear every answer:** descriptions and answers are read aloud with text-to-speech.
- **Guided start:** onboarding screens and a short tutorial.

## How it works

```
Flutter app  ──photo/video──▶  Flask server  ──▶  OpenAI vision model
     ▲                              │
     └──── description, read aloud ◀┘
```

1. The app uploads the photo or video to the server (`/upload`).
2. The server sends the image, or frames taken from the video, to OpenAI's vision model and returns a short description.
3. Follow-up questions go to `/image_info/<id>?query=...`, and the server answers them about the same file.

## Tech

| Part | Built with |
|---|---|
| App | Flutter and Dart: `camera`, `image_picker`, `speech_to_text`, `flutter_tts`, `http` |
| Server | Python, Flask, OpenAI API, OpenCV (video frames) |
| Experiment | A Vision Transformer image classifier in PyTorch (`PythonImageProcessing/transformer.py`) |

## Project layout

```
lib/                         Flutter app
  imagePicker.dart           capture or choose a photo or video, then upload it
  pages/functionPages/       chat (voice questions), tutorial and camera screens
  config/server.dart         address of the server
PythonImageProcessing/
  openai/api.py              Flask server
  transformer.py             Vision Transformer experiment
  image.py                   image-captioning sketch
Assets/images/               illustrations used by the app
```

## Running it

### 1. Server

```sh
cd PythonImageProcessing
python -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
export OPENAI_API_KEY=your-key-here
cd openai && python api.py
```

The server runs on port 8888. Never put your API key in the code.

### 2. App

```sh
flutter pub get
flutter run --dart-define=SERVER_URL=http://YOUR-COMPUTER-IP:8888
```

Without `SERVER_URL`, the app uses `http://10.0.2.2:8888`, which reaches a server on your computer from the Android emulator. On a real phone, use your computer's local network address, and keep the phone on the same Wi-Fi.

## Status

This is a university prototype from 2024 and is no longer maintained. Known limits:

- The server uses `gpt-4-vision-preview`, which OpenAI has retired, so it needs a current vision model before it will answer.
- Descriptions are kept in memory, so they are lost when the server restarts.
- The sign-in buttons on the onboarding screens are placeholders.
