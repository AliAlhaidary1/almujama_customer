import 'package:flutter_test/flutter_test.dart';
import 'package:sareemart_customer/core/firebase_config.dart';

void main() {
  test('customer Firebase configuration targets Almujama project', () {
    expect(FirebaseConfig.projectId, 'almujama-9183f');
    expect(FirebaseConfig.messagingSenderId, '438913630817');
    expect(
      FirebaseConfig.appId,
      '1:438913630817:android:a281bd2b1024c22a686020',
    );
  });
}
