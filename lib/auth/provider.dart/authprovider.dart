// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';

// class AuthProvider with ChangeNotifier {
//   final FirebaseAuth _auth = FirebaseAuth.instance;

//   bool isLoading = false;
//   String statusMessage = '';

//   void _setLoading(bool value) {
//     isLoading = value;
//     notifyListeners();
//   }

//   void _setMessage(String message) {
//     statusMessage = message;
//     notifyListeners();
//   }

//   void verifyPhoneNumber(
//     BuildContext context,
//     String phoneNumber,
//     Function(String verificationId) onCodeSent,
//   ) async {
//     _setLoading(true);
//     try {
//       await _auth.verifyPhoneNumber(
//         phoneNumber: phoneNumber,
//         timeout: const Duration(seconds: 60),
//         verificationCompleted: (PhoneAuthCredential credential) async {
//           await _auth.signInWithCredential(credential);
//           _setMessage('Auto-verification complete');
//         },
//         verificationFailed: (FirebaseAuthException e) {
//           _setMessage('Verification failed: ${e.message}');
//         },
//         codeSent: (String verificationId, int? resendToken) {
//           _setLoading(false);
//           onCodeSent(verificationId);
//         },
//         codeAutoRetrievalTimeout: (String verificationId) {},
//       );
//     } catch (e) {
//       _setMessage('Error: $e');
//     } finally {
//       _setLoading(false);
//     }
//   }

//   Future<void> verifyOTP(String verificationId, String smsCode) async {
//     _setLoading(true);
//     try {
//       final credential = PhoneAuthProvider.credential(
//         verificationId: verificationId,
//         smsCode: smsCode,
//       );
//       await _auth.signInWithCredential(credential);
//       _setMessage('Logged in successfully');
//     } catch (e) {
//       _setMessage('OTP Verification failed');
//     } finally {
//       _setLoading(false);
//     }
//   }
// }
import 'package:bookfilim/auth/service/api_service.dart';
import 'package:flutter/material.dart';


class AuthProvider with ChangeNotifier {
  final MessageCentralApi _api = MessageCentralApi();

  bool _isLoading = false;
  String _statusMessage = "";
  String? _verificationId;

  bool get isLoading => _isLoading;
  String get statusMessage => _statusMessage;
  String? get verificationId => _verificationId;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setMessage(String message) {
    _statusMessage = message;
    notifyListeners();
  }

  /// 🔹 Send OTP
  Future<void> sendOtp(String mobileNumber) async {
    _setLoading(true);
    _setMessage("");

    try {
      final response = await _api.sendOtp(mobileNumber);
      _verificationId = response["data"]["verificationId"];
      _setMessage("OTP sent successfully ✅");
    } catch (e) {
      _setMessage("Failed to send OTP ❌: $e");
    } finally {
      _setLoading(false);
    }
  }

  /// 🔹 Verify OTP
  Future<void> verifyOTP({
    required String mobileNumber,
    required String code,
  }) async {
    if (_verificationId == null) {
      _setMessage("No verification ID found. Send OTP first.");
      return;
    }

    _setLoading(true);
    _setMessage("");

    try {
      final response = await _api.validateOtp(
        mobileNumber: mobileNumber,
        verificationId: _verificationId!,
        code: code,
      );

      if (response["status"] == "SUCCESS") {
        _setMessage("Logged in successfully 🎉");
      } else {
        _setMessage("Invalid OTP ❌");
      }
    } catch (e) {
      _setMessage("Error verifying OTP ❌: $e");
    } finally {
      _setLoading(false);
    }
  }
}
