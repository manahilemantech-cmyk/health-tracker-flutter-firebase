// Generated Firebase options for health-tracker-flutter-48291 (Android).
// To add iOS/Web/Desktop configs later, run `flutterfire configure`.

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'DefaultFirebaseOptions have not been configured for web. '
        'Run `flutterfire configure` to add web support.',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are currently configured for Android only. '
          'Run `flutterfire configure` to add other platforms.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBAPZ9huk05YVItV1_ZKlOU8Na2kZRPmhA',
    appId: '1:849957582758:android:facc030efab7fcbaae4167',
    messagingSenderId: '849957582758',
    projectId: 'health-tracker-flutter-48291',
    storageBucket: 'health-tracker-flutter-48291.firebasestorage.app',
  );
}
