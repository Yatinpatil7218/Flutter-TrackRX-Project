// import 'dart:async';
// import 'dart:math';

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:trackrx/manufacturer/manufaturerregister.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// import 'homepage.dart';

// class Login extends StatefulWidget {
//   const Login({Key? key}) : super(key: key);

//   @override
//   State<Login> createState() => _LoginState();
// }

// class _LoginState extends State<Login> {
//   bool hidePassword = true;
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//   final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

//   late PageController _pageController;
//   int _currentPage = 0;
//   late Timer _timer;

//   @override
//   void initState() {
//     super.initState();
//     _pageController = PageController(initialPage: 0);

//     _timer = Timer.periodic(Duration(seconds: 3), (Timer timer) {
//       if (_currentPage < 4) {
//         _currentPage++;
//         _pageController.animateToPage(
//           _currentPage,
//           duration: Duration(milliseconds: 600),
//           curve: Curves.easeInOut,
//         );
//       } else {
//         // Loop back to the first page without animation
//         _currentPage = 0;
//         _pageController.jumpToPage(_currentPage);
//       }
//     });
//   }

//   @override
//   void dispose() {
//     _timer.cancel();
//     _pageController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final screenHeight = MediaQuery.of(context).size.height;
//     final screenWidth = MediaQuery.of(context).size.width;

//     return Scaffold(
//       body: SingleChildScrollView(
//         child: Stack(
//           children: [
//             // Background Image
//             Column(
//               children: [
//                 SizedBox(
//                   height: screenHeight,
//                   width: screenWidth,
//                   child: PageView(
//                     controller: _pageController,
//                     onPageChanged: (index) {
//                       setState(() {
//                         _currentPage = index;
//                       });
//                     },
//                     children: [
//                       Image.asset(
//                         "assets/manufacturer/logb1.jpg",
//                         fit: BoxFit.cover,
//                       ),
//                       Image.asset(
//                         "assets/manufacturer/logb5.jpg",
//                         fit: BoxFit.cover,
//                       ),
//                       Image.asset(
//                         "assets/manufacturer/logb2.jpg",
//                         fit: BoxFit.cover,
//                       ),
//                       Image.asset(
//                         "assets/manufacturer/logb3.jpg",
//                         fit: BoxFit.cover,
//                       ),
//                       Image.asset(
//                         "assets/manufacturer/logb4.jpg",
//                         fit: BoxFit.cover,
//                       ),
//                     ],
//                   ),

//                   // loadingBuilder: (context, child, loadingProgress) {
//                   //   if (loadingProgress == null) return child;
//                   //   return const Center(child: CircularProgressIndicator());
//                   // },
//                 ),
//               ],
//             ),

//             // Login Form
//             Padding(
//               padding: const EdgeInsets.only(top: 250, left: 30),
//               child: Container(
//                 width: screenWidth * 0.85,
//                 padding:
//                     const EdgeInsets.symmetric(vertical: 20, horizontal: 30),
//                 decoration: BoxDecoration(
//                   color: Colors.white70,
//                   borderRadius: BorderRadius.circular(20),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.1),
//                       blurRadius: 10,
//                       offset: const Offset(0, 5),
//                     ),
//                   ],
//                 ),
//                 child: SingleChildScrollView(
//                   dragStartBehavior: DragStartBehavior.start,
//                   child: Column(
//                     children: [
//                       Text(
//                         "Sign in",
//                         style: GoogleFonts.almarai(
//                           fontSize: 36,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       const SizedBox(height: 20),
//                       _buildTextField(
//                         controller: emailController,
//                         label: "Enter Email",
//                         isPassword: false,
//                       ),
//                       const SizedBox(height: 20),
//                       _buildTextField(
//                         controller: passwordController,
//                         label: "Password",
//                         isPassword: true,
//                       ),
//                       const SizedBox(height: 10),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           const Text("Don't have an account? ",
//                               style: TextStyle(color: Colors.black54)),
//                           GestureDetector(
//                             onTap: () {
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) => const Register(),
//                                 ),
//                               );
//                             },
//                             child: const Text(
//                               "Register now!",
//                               style: TextStyle(
//                                 color: Colors.blue,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 30),
//                       ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 40, vertical: 15),
//                           backgroundColor:
//                               const Color.fromRGBO(117, 164, 136, 1.0),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                         ),
//                         onPressed: () {
//                           if (emailController.text.trim().isNotEmpty &&
//                               passwordController.text.trim().isNotEmpty) {
//                             // try{
//                             //   await _firebaseAuth.signInWithEmailAndPassword(email: emailController.text, password: passwordController.text);

//                             Navigator.of(context).pushReplacement(
//                                 MaterialPageRoute(builder: (context) {
//                               return Home(
//                                   // email:UserCredential.user!.email!,
//                                   );
//                             }));
//                           } else {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               const SnackBar(
//                                 content: Text(
//                                   "Please enter valid credentials!",
//                                   style: TextStyle(color: Colors.white),
//                                 ),
//                                 backgroundColor: Colors.red,
//                               ),
//                             );
//                           }
//                         },
//                         //onPressed: () {},
//                         child: const Padding(
//                           padding: EdgeInsets.only(left: 5, right: 5),
//                           child: Text(
//                             "Sign in",
//                             style: TextStyle(
//                               fontSize: 20,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildTextField({
//     required TextEditingController controller,
//     required String label,
//     required bool isPassword,
//   }) {
//     return TextField(
//       controller: controller,
//       obscureText: isPassword && hidePassword,
//       decoration: InputDecoration(
//         labelText: label,
//         suffixIcon: isPassword
//             ? GestureDetector(
//                 onTap: () {
//                   setState(() {
//                     hidePassword = !hidePassword;
//                   });
//                 },
//                 child: Icon(
//                   hidePassword ? Icons.visibility_off : Icons.visibility,
//                 ),
//               )
//             : null,
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(10),
//         ),
//       ),
//     );
//   }
// }
