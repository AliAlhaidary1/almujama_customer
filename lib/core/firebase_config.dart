import 'package:firebase_core/firebase_core.dart';

/// إعدادات Android العامة لتطبيق عميل Almujama.
/// معرّف مشروع Firebase التقني هو `almujama-9183f`.
/// تُستخدم كخيار احتياطي عندما لا تكون إعدادات الخادم قد حُمّلت بعد.
class FirebaseConfig {
  static const String apiKey = 'AIzaSyCTRiPEpnEIibKrSsiqfJqKVXhLOp3EMOk';
  static const String appId = '1:438913630817:android:a281bd2b1024c22a686020';
  static const String messagingSenderId = '438913630817';
  static const String projectId = 'almujama-9183f';
  static const String storageBucket = 'almujama-9183f.firebasestorage.app';
  static const String authDomain = 'almujama-9183f.firebaseapp.com';

  static const FirebaseOptions options = FirebaseOptions(
    apiKey: apiKey,
    appId: appId,
    messagingSenderId: messagingSenderId,
    projectId: projectId,
    storageBucket: storageBucket,
    authDomain: authDomain,
  );
}
