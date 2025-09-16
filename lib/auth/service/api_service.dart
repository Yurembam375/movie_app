import 'dart:convert';
import 'package:http/http.dart' as http;

class MessageCentralApi {
  final String baseUrl = "https://cpaas.messagecentral.com/verification/v3";
  final String authToken =
      "eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJDLUQxRTMzMzI5NkUyMjQ5NiIsImlhdCI6MTc1Njg5NDU3OCwiZXhwIjoxOTE0NTc0NTc4fQ.WrRruPF2EclUDdGRI8t3ycPjQ_a2n0jB1gOzsIGx5KTFNNJCxhM7h1XPR5Itd3ZdDdBM-YiB9V2e6aNrJLLBQw";

  /// 🔹 Send OTP
  Future<Map<String, dynamic>> sendOtp(String mobileNumber) async {
    final url = Uri.parse(
        "$baseUrl/send?countryCode=91&customerId=C-D1E333296E22496&flowType=SMS&mobileNumber=$mobileNumber");

    final response = await http.post(
      url,
      headers: {
        "authToken": authToken,
        "Content-Type": "text/plain",
      },
      body: "",
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to send OTP: ${response.body}");
    }
  }

  /// 🔹 Validate OTP
  Future<Map<String, dynamic>> validateOtp({
    required String mobileNumber,
    required String verificationId,
    required String code,
  }) async {
    final url = Uri.parse(
        "$baseUrl/validateOtp?countryCode=91&mobileNumber=$mobileNumber&verificationId=$verificationId&customerId=C-D1E333296E22496&code=$code");

    final response = await http.get(
      url,
      headers: {
        "authToken": authToken,
      },
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to validate OTP: ${response.body}");
    }
  }
}
