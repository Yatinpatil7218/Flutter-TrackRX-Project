// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
// import 'package:trackrx/Patient/patient.dart';

// class SplashScreen extends StatelessWidget {
//   const SplashScreen({super.key});

//   void navigate(BuildContext context) {
//     Future.delayed(const Duration(seconds: 5), () async {
//       bool status = false;

//       print("Navigate to home");
//       Navigator.of(context)
//           .pushReplacement(MaterialPageRoute(builder: (context) {
//         return Patient_UI();
//       }));
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     print("In Build");
//     navigate(context);
//     return Scaffold(
//         body: Center(
//             child: SizedBox(
//       width: MediaQuery.of(context).size.width,
//       height: 2200,
//       child: Image.asset("assets/TrackRx.png"),
//     )));
//   }
// }
