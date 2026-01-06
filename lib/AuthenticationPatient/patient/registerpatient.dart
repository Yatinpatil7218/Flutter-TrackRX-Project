import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

import '../../Patient/widget/imagepicker.dart';

class Registerpatient extends StatefulWidget {
  Registerpatient({super.key});

  @override
  State<Registerpatient> createState() => _RegisterpatientState();
}

final ImagePicker imagePicker = ImagePicker();
XFile? selectfile;

class _RegisterpatientState extends State<Registerpatient> {
  TextEditingController EmailControl = TextEditingController();
  TextEditingController PatienName = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController Age = TextEditingController();
  TextEditingController Gender = TextEditingController();
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
            child: Text(
          "Register",
          style: GoogleFonts.poppins(fontSize: 30, color: Colors.white),
        )),
        backgroundColor: const Color.fromRGBO(117, 164, 136, 10.0),
      ),
      body: Padding(
        padding:
            const EdgeInsets.only(left: 40, right: 40, top: 100, bottom: 70),
        child: Container(
          //width: 300,
          //height: 500,
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(10)),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text(
                      "Register",
                      style: GoogleFonts.jost(
                          fontSize: 25, fontWeight: FontWeight.bold),
                    ),
                  ),

                  GestureDetector(
                    onTap: () async {
                      selectfile = await imagePicker.pickImage(
                          source: ImageSource.gallery);
                      if (selectfile != null) {
                        log("File${selectfile!.path}");
                        setState(() {});
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(top: 45.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Stack(children: [
                            Container(
                                height: 100,
                                width: 100,
                                clipBehavior: Clip.antiAlias,
                                decoration:
                                    BoxDecoration(shape: BoxShape.circle),
                                child: (selectfile == null)
                                    ? const Icon(
                                        Icons.account_circle,
                                        color: Color.fromARGB(255, 37, 61, 179),
                                        size: 150,
                                      )
                                    : Image.file(
                                        File(selectfile!.path),
                                        fit: BoxFit.cover,
                                      )),
                            Positioned(
                                bottom: 5,
                                right: 5,
                                child: Container(
                                    decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Color.fromARGB(255, 37, 61, 179),
                                    ),
                                    child: const Icon(
                                      Icons.add,
                                      color: Colors.white,
                                      size: 18,
                                    )))
                          ]),
                        ],
                      ),
                    ),
                  ),
                  //const SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: TextField(
                      controller: EmailControl,
                      decoration: InputDecoration(
                          hintText: "Enter Email",
                          hintStyle: const TextStyle(color: Colors.black26),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide:
                                  const BorderSide(color: Colors.black))),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: TextField(
                      controller: PatienName,
                      decoration: InputDecoration(
                          hintText: "Patient Name",
                          hintStyle: const TextStyle(color: Colors.black26),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide:
                                  const BorderSide(color: Colors.black))),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: TextField(
                      controller: password,
                      decoration: InputDecoration(
                          hintText: "Password",
                          hintStyle: const TextStyle(color: Colors.black26),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide:
                                  const BorderSide(color: Colors.black))),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextField(
                      controller: Age,
                      // obscureText: hide,
                      decoration: InputDecoration(
                          hintText: "Age",
                          hintStyle: const TextStyle(color: Colors.black26),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide:
                                  const BorderSide(color: Colors.black))),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextField(
                      controller: Gender,
                      // obscureText: hide,
                      decoration: InputDecoration(
                          hintText: "Gender",
                          hintStyle: const TextStyle(color: Colors.black26),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide:
                                  const BorderSide(color: Colors.black))),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  GestureDetector(
                    onTap: () async {
                      if (EmailControl.text.trim().isNotEmpty &&
                          PatienName.text.trim().isNotEmpty &&
                          password.text.trim().isNotEmpty &&
                          Age.text.trim().isNotEmpty &&
                          Gender.text.trim().isNotEmpty) {
                        try {
                          UserCredential userCredential = await _firebaseAuth
                              .createUserWithEmailAndPassword(
                                  email: EmailControl.text.trim(),
                                  password: password.text.trim());

                          log("us:$userCredential");
                          log("signup succeefully");
                          String fileName =
                              selectfile!.name + DateTime.now().toString();
                          //data added to storage image'

                          await MyImagepicker.uplodImage(FileName: fileName);
                          //get url from storage
                          String url = await MyImagepicker.downLoadImageUrl(
                              FileName: fileName);
                          Map<String, dynamic> data = {
                            "emailId": EmailControl.text.trim(),
                            "Ppassword": password.text.trim(),
                            "age": Age.text.trim(),
                            "gender": Gender.text.trim(),
                            "PatientName": PatienName.text.trim(),
                            "imageurl": url
                          };
                          FirebaseFirestore.instance
                              .collection("user")
                              .doc(EmailControl.text.trim())
                              .set(data);
                          // await  Sharedprefencepatient.StoredPData(Pemail: userCredential.user!.email!, passwordpatient: password.text.trim(), PAge: Age.text.trim(), Pgender: Gender.text.trim(), ptype:"patient", patientName:PatienName.text.trim());
                        } on FirebaseAuthException catch (error) {
                          log("ctach:$error");
                        }
                      } else {
                        log("Is enter valid data");
                      }
                      Navigator.of(context).pop();
                    },
                    child: Container(
                      height: 50,
                      width: 350,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: const Color.fromRGBO(117, 164, 136, 0.8),
                      ),
                      child: const Center(
                        child: Text(
                          "Sign Up",
                          style: TextStyle(
                              fontSize: 23, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}



















// import 'dart:developer';

// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';

// import '../showsnackbar.dart';

// class RegisterScreen extends StatefulWidget {
//   const RegisterScreen({super.key});
//   @override
//   State<RegisterScreen> createState() => _RegisterScreenState();
// }

// class _RegisterScreenState extends State<RegisterScreen> {
//   final TextEditingController _emailTextEditingController =
//       TextEditingController();
//   final TextEditingController _passwordTextEditingController =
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
//             "Register",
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
//                   borderSide: BorderSide(
//                     color: Colors.white,
//                   ),
//                 ),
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
//               controller: _passwordTextEditingController,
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
//                   _passwordTextEditingController.text.trim().isNotEmpty) {
//                 try {
//                   UserCredential userCredential =
//                       await _firebaseAuth.createUserWithEmailAndPassword(
//                     email: _emailTextEditingController.text.trim(),
//                     password: _passwordTextEditingController.text.trim(),
//                   );
//                   log("USER CREDENTIALS : $UserCredential ");

//                   Showsnackbar.showsnackbar(
//                     message: "User Register Successfully",
//                     context: context,
//                   );
//                   Navigator.of(context).pop();
//                 } on FirebaseAuthException catch (error) {
//                   log("${error.code}");
//                   log("${error.message}");
//                   Showsnackbar.showsnackbar(
//                     message: error.message!,
//                     context: context,
//                   );
//                 }
//               } else {
//                 Showsnackbar.showsnackbar(
//                   message: "please enter valid fields",
//                   context: context,
//                 );
//               }
//             },
//             child: Container(
//               decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(30.0)),
//               padding:
//                   const EdgeInsets.symmetric(horizontal: 30.0, vertical: 5.0),
//               child: const Text(
//                 "Register User",
//                 style: TextStyle(
//                   fontSize: 25,
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(
//             height: 40,
//           ),
//         ],
//       ),
//     );
//   }
// }
