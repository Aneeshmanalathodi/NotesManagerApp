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
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBguFe2ZSnFVwlcpX_LwWQqz4tZ65nK4LM',
    appId: '1:435046168386:web:cf7f20dfe24c1cd141badb',
    messagingSenderId: '435046168386',
    projectId: 'notesmanagerapp-6e3e3',
    authDomain: 'notesmanagerapp-6e3e3.firebaseapp.com',
    storageBucket: 'notesmanagerapp-6e3e3.firebasestorage.app',
    measurementId: 'G-07Z4CK16YM',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyA9-d_gy1c9ykX1LAGmGyA2okQE9Rj3Zbo',
    appId: '1:435046168386:android:6621c8d9b43b46b741badb',
    messagingSenderId: '435046168386',
    projectId: 'notesmanagerapp-6e3e3',
    storageBucket: 'notesmanagerapp-6e3e3.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDWECosnpWvz1-AwCVhN5P51SMRvVF-2j0',
    appId: '1:435046168386:ios:f250a6da9c6f63d141badb',
    messagingSenderId: '435046168386',
    projectId: 'notesmanagerapp-6e3e3',
    storageBucket: 'notesmanagerapp-6e3e3.firebasestorage.app',
    iosBundleId: 'com.example.notesmanagersapp',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyDWECosnpWvz1-AwCVhN5P51SMRvVF-2j0',
    appId: '1:435046168386:ios:f250a6da9c6f63d141badb',
    messagingSenderId: '435046168386',
    projectId: 'notesmanagerapp-6e3e3',
    storageBucket: 'notesmanagerapp-6e3e3.firebasestorage.app',
    iosBundleId: 'com.example.notesmanagersapp',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyBguFe2ZSnFVwlcpX_LwWQqz4tZ65nK4LM',
    appId: '1:435046168386:web:d0b68dda981fd44e41badb',
    messagingSenderId: '435046168386',
    projectId: 'notesmanagerapp-6e3e3',
    authDomain: 'notesmanagerapp-6e3e3.firebaseapp.com',
    storageBucket: 'notesmanagerapp-6e3e3.firebasestorage.app',
    measurementId: 'G-1SYNSMWX4N',
  );
}
