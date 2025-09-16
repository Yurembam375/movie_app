// // ignore: file_names
// import 'package:bookfilim/auth/provider.dart/authprovider.dart';
// import 'package:bookfilim/otpscreen.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// class Signupscreen extends StatefulWidget {
//   const Signupscreen({super.key});

//   @override
//   State<Signupscreen> createState() => _SignupscreenState();
// }

// class _SignupscreenState extends State<Signupscreen> {
//   final Color darkColor = const Color(0xFF0E0C1D);
//   final Color accentColor = const Color(0xFF9C27B0);
//   final Color inputFillColor = const Color(0xFF1F1B2E);

//   final TextEditingController _phoneController = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: darkColor,
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             const SizedBox(height: 50),
//             const Align(
//               alignment: AlignmentDirectional.centerStart,
//               child: Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 20),
//                 child: Text(
//                   'Login or Sign up',
//                   style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 26,
//                       fontWeight: FontWeight.bold),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 20),
//             const Align(
//               alignment: AlignmentDirectional.centerStart,
//               child: Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 20),
//                 child: Text(
//                   'Enter your mobile number',
//                   style: TextStyle(color: Colors.white70, fontSize: 16),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 20),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 20),
//               child: TextField(
//                 controller: _phoneController,
//                 keyboardType: TextInputType.phone,
//                 decoration: InputDecoration(
//                   prefixText: '+91 ',
//                   prefixStyle: const TextStyle(color: Colors.white),
//                   labelText: 'Mobile Number',
//                   labelStyle: const TextStyle(color: Colors.white),
//                   enabledBorder: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(10),
//                     borderSide: const BorderSide(color: Colors.transparent),
//                   ),
//                   focusedBorder: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(10),
//                     borderSide: BorderSide(color: accentColor),
//                   ),
//                   filled: true,
//                   fillColor: inputFillColor,
//                 ),
//                 style: const TextStyle(color: Colors.white),
//               ),
//             ),
//             const SizedBox(height: 20),
//             SizedBox(
//               width: MediaQuery.of(context).size.width * 0.9,
//               height: 55,
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: accentColor,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                 ),
//                 onPressed: () {
//                   final phone = _phoneController.text.trim();
//                   if (phone.isEmpty || phone.length < 10) {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       const SnackBar(
//                           content: Text('Please enter a valid number')),
//                     );
//                     return;
//                   }

//                   final authProvider =
//                       Provider.of<AuthProvider>(context, listen: false);
//                   authProvider.verifyPhoneNumber(
//                     context,
//                     '+91$phone',
//                     (verificationId) {
//                       Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                               builder: (_) =>
//                                   Otpscreen(verificationId: verificationId)));
//                     },
//                   );
//                 },
//                 child: const Text(
//                   'Send OTP',
//                   style: TextStyle(color: Colors.white, fontSize: 16),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 10),

//             /// Loading + Status
//             Consumer<AuthProvider>(
//               builder: (context, provider, _) {
//                 if (provider.isLoading) {
//                   return const Padding(
//                     padding: EdgeInsets.all(10),
//                     child: CircularProgressIndicator(),
//                   );
//                 }
//                 if (provider.statusMessage.isNotEmpty) {
//                   return Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: Text(
//                       provider.statusMessage,
//                       style: const TextStyle(color: Colors.white70),
//                     ),
//                   );
//                 }
//                 return const SizedBox.shrink();
//               },
//             ),

//             const SizedBox(height: 30),
//             const Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Expanded(
//                   child: Divider(
//                     color: Colors.white30,
//                     thickness: 1,
//                     indent: 20,
//                     endIndent: 10,
//                   ),
//                 ),
//                 Text(
//                   'OR',
//                   style: TextStyle(color: Colors.white54, fontSize: 16),
//                 ),
//                 Expanded(
//                   child: Divider(
//                     color: Colors.white30,
//                     thickness: 1,
//                     indent: 10,
//                     endIndent: 20,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 20),

//             GestureDetector(
//               onTap: () {},
//               child: Container(
//                 width: MediaQuery.of(context).size.width * 0.9,
//                 height: 55,
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.white30),
//                   borderRadius: BorderRadius.circular(13),
//                   color: inputFillColor,
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Image.asset('asset/image/flat-color-icons_google.png',
//                         height: 40),
//                     const SizedBox(width: 20),
//                     const Text(
//                       'Continue with Google',
//                       style: TextStyle(color: Colors.white, fontSize: 16),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             const SizedBox(height: 20),

//             GestureDetector(
//               onTap: () {},
//               child: Container(
//                 width: MediaQuery.of(context).size.width * 0.9,
//                 height: 55,
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.white30),
//                   borderRadius: BorderRadius.circular(13),
//                   color: inputFillColor,
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Image.asset('asset/image/ic_baseline-apple.png',
//                         height: 40),
//                     const SizedBox(width: 20),
//                     const Text(
//                       'Continue with Apple',
//                       style: TextStyle(color: Colors.white, fontSize: 16),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             const SizedBox(height: 30),
//             const Padding(
//               padding: EdgeInsets.symmetric(horizontal: 30),
//               child: Text(
//                 'By tapping Continue with Apple or Google you agree to our Terms of Use and Privacy Policy',
//                 textAlign: TextAlign.center,
//                 style: TextStyle(color: Colors.white54, fontSize: 12),
//               ),
//             ),
//             const SizedBox(height: 30),
//           ],
//         ),
//       ),
//     );
//   }
// }
// ignore: file_names
import 'package:bookfilim/auth/provider.dart/authprovider.dart';
import 'package:bookfilim/otpscreen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Signupscreen extends StatefulWidget {
  const Signupscreen({super.key});

  @override
  State<Signupscreen> createState() => _SignupscreenState();
}

class _SignupscreenState extends State<Signupscreen> {
  final Color darkColor = const Color(0xFF0E0C1D);
  final Color accentColor = const Color(0xFF9C27B0);
  final Color inputFillColor = const Color(0xFF1F1B2E);

  final TextEditingController _phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 50),
            const Align(
              alignment: AlignmentDirectional.centerStart,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Login or Sign up',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Align(
              alignment: AlignmentDirectional.centerStart,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Enter your mobile number',
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  prefixText: '+91 ',
                  prefixStyle: const TextStyle(color: Colors.white),
                  labelText: 'Mobile Number',
                  labelStyle: const TextStyle(color: Colors.white),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Colors.transparent),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: accentColor),
                  ),
                  filled: true,
                  fillColor: inputFillColor,
                ),
                style: const TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.9,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: accentColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () async {
                  final phone = _phoneController.text.trim();
                  if (phone.isEmpty || phone.length < 10) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text('Please enter a valid number')),
                    );
                    return;
                  }

                  final authProvider =
                      Provider.of<AuthProvider>(context, listen: false);

                  await authProvider.sendOtp(phone);

                  if (authProvider.verificationId != null) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => Otpscreen(
                          mobileNumber: phone,
                          verificationId: authProvider.verificationId!,
                        ),
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Failed to send OTP")),
                    );
                  }
                },
                child: const Text(
                  'Send OTP',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(height: 10),

            /// Loading + Status
            Consumer<AuthProvider>(
              builder: (context, provider, _) {
                if (provider.isLoading) {
                  return const Padding(
                    padding: EdgeInsets.all(10),
                    child: CircularProgressIndicator(),
                  );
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

            const SizedBox(height: 30),
            // --- The rest (Google, Apple buttons, etc.) remain same ---
          ],
        ),
      ),
    );
  }
}
