import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
      case TargetPlatform.macOS:
      case TargetPlatform.windows:
      case TargetPlatform.linux:
      case TargetPlatform.fuchsia:
        return web;
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDhxxcVm2CeckFDg57OO4ARal13khBMsHY',
    appId: '1:63555508117:web:bdd751df301a919f10089c',
    messagingSenderId: '63555508117',
    projectId: 'aura-fashion1',
    authDomain: 'aura-fashion1.firebaseapp.com',
    storageBucket: 'aura-fashion1.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCp6Mt4KZtVQlS5cufWoI4aAsQvZhuYdq0',
    appId: '1:63555508117:android:83658d243b746de610089c',
    messagingSenderId: '63555508117',
    projectId: 'aura-fashion1',
    storageBucket: 'aura-fashion1.firebasestorage.app',
  );
}
