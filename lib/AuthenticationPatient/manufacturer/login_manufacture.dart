import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:trackrx/AuthenticationPatient/manufacturer/registermanufacturer.dart';
import 'package:trackrx/Patient/patient.dart';
import 'package:trackrx/manufacturer/homepage.dart';

import '../SharedPrefencepatient.dart';
import '../forgotpass.dart';

class manufacturerlogin extends StatefulWidget {
  const manufacturerlogin({super.key});

  @override
  State<manufacturerlogin> createState() => _manufacturerloginState();
}

class _manufacturerloginState extends State<manufacturerlogin> {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  TextEditingController emailcontrol = TextEditingController();
  TextEditingController password = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const SizedBox(
            height: 50,
          ),
          const Text(
            "Login ",
            style: TextStyle(fontSize: 20),
          ),
          const SizedBox(
            height: 30,
          ),
          TextField(
            controller: emailcontrol,
            decoration: const InputDecoration(
                border: OutlineInputBorder(), hintText: "Emailid"),
          ),
          const SizedBox(
            height: 15,
          ),
          TextField(
            controller: password,
            decoration: const InputDecoration(
                border: OutlineInputBorder(), hintText: "password"),
          ),
          const SizedBox(
            height: 15,
          ),
          GestureDetector(
            onTap: () async {
              if (emailcontrol.text.trim().isNotEmpty &&
                  password.text.trim().isNotEmpty) {
                try {
                  UserCredential userCredential =
                      await _firebaseAuth.signInWithEmailAndPassword(
                          email: emailcontrol.text.trim(),
                          password: password.text.trim());
                  log("In try Manufacutere");
                  log("islogin:${Sharedprefencepatient.isLogin}");
                  log("c2w:$userCredential");

                  await Sharedprefencepatient.StoredPData(
                      ptype: "manufacturer",
                      Email: userCredential.user!.email!,
                      isLogin: true);
                  log("islogin:${Sharedprefencepatient.isLogin}");
                  if (Sharedprefencepatient.ptype == "manufacturer" &&
                      Sharedprefencepatient.isLogin == true) {
                    Navigator.of(context)
                        .pushReplacement(MaterialPageRoute(builder: (context) {
                      return Home();
                    }));
                  } else {
                    log("In in manufacturer else");
                  }
                } on FirebaseAuthException catch (error) {
                  log("Eroror is succesfully");
                  log("error:$error");
                }
                emailcontrol.clear();
                password.clear();
              }
            },
            child: Container(
              width: 80,
              height: 40,
              color: Colors.blue,
              child: const Center(
                child: Text(
                  "login",
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (context) {
                return Registermanufacturer();
              }));
            },
            child: Container(
              child: Text("Register"),
            ),
          ),
          SizedBox(
            height: 20,
          ),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (context) {
                return ForgotPassword();
              }));
            },
            child: Container(
              child: Text("Forgot Password"),
            ),
          )
        ],
      ),
    ));
  }
}





























// import 'dart:developer';

// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:trackrx/Patient/patient.dart';
// import 'package:trackrx/manufacturer/homepage.dart';

// import '../manufacturer/registerui.dart';
// import '2sessiondata.dart';
// import '../showsnackbar.dart';

// class LoginScreen2 extends StatefulWidget {
//   const LoginScreen2({super.key});
//   @override
//   State<LoginScreen2> createState() => _LoginScreen2State();
// }

// class _LoginScreen2State extends State<LoginScreen2> {
//   final TextEditingController _emailTextEditingController =
//       TextEditingController();
//   final TextEditingController _passwordtextEditingController =
//       TextEditingController();
//   final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
//   bool _showPassword = false;
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           const Text(
//             "Login",
//             style: TextStyle(
//               fontSize: 40,
//               color: Colors.white,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           const SizedBox(height: 20),
//           Padding(
//             padding: const EdgeInsets.all(15.0),
//             child: TextField(
//               controller: _emailTextEditingController,
//               style: const TextStyle(
//                 color: Colors.white,
//                 fontSize: 20,
//               ),
//               decoration: const InputDecoration(
//                 hintText: "Enter your email",
//                 hintStyle: TextStyle(
//                   color: Colors.white,
//                   fontSize: 20,
//                 ),
//                 border: OutlineInputBorder(
//                     // borderSide: BorderSide(
//                     //   color: Color.fromARGB(255, 252, 3, 3),
//                     // ),
//                     ),
//                 enabledBorder: OutlineInputBorder(
//                   borderSide: BorderSide(
//                     color: Colors.white,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(
//             height: 10,
//           ),
//           Padding(
//             padding: const EdgeInsets.all(15),
//             child: TextField(
//               controller: _passwordtextEditingController,
//               style: const TextStyle(
//                 color: Colors.white,
//                 fontSize: 20,
//               ),
//               obscureText: _showPassword,
//               decoration: InputDecoration(
//                   hintText: "Enter your password",
//                   border: const OutlineInputBorder(
//                     borderSide: BorderSide(
//                       color: Colors.white,
//                     ),
//                   ),
//                   hintStyle: const TextStyle(
//                     color: Colors.white,
//                     fontSize: 20,
//                   ),
//                   enabledBorder: const OutlineInputBorder(
//                     borderSide: BorderSide(
//                       color: Colors.white,
//                     ),
//                   ),
//                   suffixIcon: GestureDetector(
//                     onTap: () {
//                       _showPassword = !_showPassword;
//                       setState(() {});
//                     },
//                     child: Icon(
//                       (_showPassword) ? Icons.visibility_off : Icons.visibility,
//                       color: Colors.white,
//                     ),
//                   )),
//             ),
//           ),
//           const SizedBox(
//             height: 20,
//           ),
//           GestureDetector(
//             onTap: () async {
//               if (_emailTextEditingController.text.trim().isNotEmpty &&
//                   _passwordtextEditingController.text.trim().isNotEmpty) {
//                 try {
//                   UserCredential userCredential =
//                       await _firebaseAuth.signInWithEmailAndPassword(
//                     email: _emailTextEditingController.text,
//                     password: _passwordtextEditingController.text,
//                   );
//                   log("CEW :UserCredentials: ${userCredential.user!.email!}");

//                   await SessionData2.storeSessionData2(
//                     loginData2: true,
//                     emailId2: userCredential.user!.email!,
//                   );

//                   Navigator.of(context).pushReplacement(
//                     MaterialPageRoute(
//                       builder: (context) {
//                         return Home(
//                           email2: userCredential.user!.email!,
//                         );
//                       },
//                     ),
//                   );
//                 } on FirebaseAuthException catch (error) {
//                   log("C2W : ERROR :${error.code}");
//                   log("C2W : ERROR :${error.message}");
//                   Showsnackbar.showsnackbar(
//                     message: error.code,
//                     context: context,
//                   );
//                 }
//               }
//             },
//             child: Container(
//               decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(30.0)),
//               padding:
//                   const EdgeInsets.symmetric(horizontal: 30.0, vertical: 5.0),
//               child: const Text(
//                 "Login",
//                 style: TextStyle(
//                   fontSize: 25,
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(
//             height: 40,
//           ),
//           GestureDetector(
//             onTap: () {
//               Navigator.of(context).push(MaterialPageRoute(
//                 builder: (context) {
//                   return const RegisterScreen();
//                 },
//               ));
//             },
//             child: const Text(
//               "Create new account ? Register",
//               style: TextStyle(
//                 fontSize: 18,
//                 color: Colors.white,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
