/// Address of the EchoVision Python server.
///
/// Pass your own when running the app, for example:
/// flutter run --dart-define=SERVER_URL=http://192.168.1.20:8888
/// The default reaches a server on your computer from the Android emulator.
const String serverUrl = String.fromEnvironment(
  'SERVER_URL',
  defaultValue: 'http://10.0.2.2:8888',
);
