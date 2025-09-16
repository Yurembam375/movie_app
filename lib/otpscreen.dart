import 'package:bookfilim/auth/provider.dart/authprovider.dart';
import 'package:bookfilim/bottomtab.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:provider/provider.dart';

class Otpscreen extends StatefulWidget {
  final String mobileNumber;
  final String verificationId;
  const Otpscreen(
      {super.key, required this.verificationId, required this.mobileNumber});

  @override
  State<Otpscreen> createState() => _OtpscreenState();
}

class _OtpscreenState extends State<Otpscreen> {
  final Color darkColor = const Color(0xFF0E0C1D);
  final Color accentColor = const Color(0xFF9C27B0);
  final Color inputBoxColor = const Color(0xFF1F1B2E);

  String otpCode = "";

  @override
  Widget build(BuildContext context) {
    Provider.of<AuthProvider>(context);

    return Scaffold(
      backgroundColor: darkColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.95,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 40),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 25),
                    child: Text(
                      'Enter Code',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 25),
                    child: Text(
                      'We sent a code to your phone number',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: OtpTextField(
                    numberOfFields: 4,
                    borderColor: accentColor,
                    focusedBorderColor: Colors.white,
                    showFieldAsBox: true,
                    fieldWidth: 45,
                    borderRadius: BorderRadius.circular(12),
                    margin: const EdgeInsets.symmetric(horizontal: 5),
                    textStyle: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                    onSubmit: (String code) {
                      otpCode = code;
                    },
                  ),
                ),
                const SizedBox(height: 30),
                Consumer<AuthProvider>(
                  builder: (context, provider, _) {
                    if (provider.isLoading) {
                      return const CircularProgressIndicator();
                    }
                    if (provider.statusMessage.isNotEmpty) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          provider.statusMessage,
                          style: const TextStyle(color: Colors.white70),
                        ),
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
                const SizedBox(height: 20),
                const Text(
                  'Didn\'t receive it?',
                  style: TextStyle(
                    color: Colors.white60,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 10),
                TextButton(
                  onPressed: () {
                    // You can resend OTP logic here if needed
                  },
                  child: Text(
                    'Resend Code',
                    style: TextStyle(
                      color: accentColor,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: accentColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      // onPressed: () async {
                      //   if (otpCode.length != 6) {
                      //     ScaffoldMessenger.of(context).showSnackBar(
                      //       const SnackBar(content: Text("Enter a valid 6-digit OTP")),
                      //     );
                      //     return;
                      //   }

                      //   final provider =
                      //       Provider.of<AuthProvider>(context, listen: false);

                      //   await provider.verifyOTP(widget.verificationId, otpCode);

                      //   if (!provider.isLoading &&
                      //       provider.statusMessage == 'Logged in successfully') {
                      //     Navigator.pushReplacement(
                      //       // ignore: use_build_context_synchronously
                      //       context,
                      //       MaterialPageRoute(builder: (_) => const Bottomtab()),
                      //     );
                      //   }
                      // },
                      onPressed: () async {
                        // if (otpCode.length != 4) {
                        //   ScaffoldMessenger.of(context).showSnackBar(
                        //     const SnackBar(
                        //         content: Text("Enter a valid 4-digit OTP")),
                        //   );
                        //   return;
                        // }

                        // final provider =
                        //     Provider.of<AuthProvider>(context, listen: false);

                        // await provider.verifyOTP(
                        //   mobileNumber: widget
                        //       .mobileNumber, // ✅ use the number from constructor
                        //   code: otpCode,
                        // );

                        // if (!provider.isLoading &&
                        //     provider.statusMessage.contains("successfully")) {
                        //   Navigator.pushReplacement(
                        //     context,
                        //     MaterialPageRoute(
                        //         builder: (_) => const Bottomtab()),
                        //   );
                        // }
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const Bottomtab()),
                          );
                      },

                      child: const Text(
                        'Sign In',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
