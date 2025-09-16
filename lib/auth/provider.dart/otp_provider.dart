import 'package:bookfilim/auth/service/api_service.dart';
import 'package:flutter/material.dart';


class OtpProvider with ChangeNotifier {
  final MessageCentralApi _api = MessageCentralApi();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _verificationId;
  String? get verificationId => _verificationId;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<void> sendOtp(String mobileNumber) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _api.sendOtp(mobileNumber);
      _verificationId = response["data"]["verificationId"];
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> validateOtp({
    required String mobileNumber,
    required String code,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      if (_verificationId == null) {
        throw Exception("No verification ID found. Please send OTP first.");
      }
      final response = await _api.validateOtp(
        mobileNumber: mobileNumber,
        verificationId: _verificationId!,
        code: code,
      );
      _isLoading = false;
      notifyListeners();
      return response["status"] == "SUCCESS";
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
}
