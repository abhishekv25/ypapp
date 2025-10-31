// File: lib/firebase_options.dart
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
      apiKey: "AIzaSyCIqooVAQCx0GKCuAvn3C53w8RDhM6dpm4",
      authDomain: "ypclass-9cf2d.firebaseapp.com",
      projectId: "ypclass-9cf2d",
      storageBucket: "ypclass-9cf2d.firebasestorage.app",
      messagingSenderId: "259927052575",
      appId: "1:259927052575:web:1b25952acf1ff767a8602a",
      measurementId: "G-97CKC3XCML"
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: "AIzaSyCIqooVAQCx0GKCuAvn3C53w8RDhM6dpm4",
    appId: "1:259927052575:android:1b25952acf1ff767a8602a",
    messagingSenderId: "259927052575",
    projectId: "ypclass-9cf2d",
    storageBucket: "ypclass-9cf2d.appspot.com",
  );

// etc...
}
