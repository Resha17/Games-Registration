import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, TargetPlatform, kIsWeb;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }

    throw UnsupportedError(
      'DefaultFirebaseOptions are not supported for this platform.',
    );
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: "AIzaSyAtT_jWNrwz7fSOa5op7m-9_0D2insttuI",
    authDomain: "gamesreg-22bba.firebaseapp.com",
    projectId: "gamesreg-22bba",
    storageBucket: "gamesreg-22bba.appspot.com",
    messagingSenderId: "933027460742",
    appId: "1:933027460742:web:f2a0baee57bd76bea98307",
    measurementId: "G-P4RV0X9489",
  );
}
