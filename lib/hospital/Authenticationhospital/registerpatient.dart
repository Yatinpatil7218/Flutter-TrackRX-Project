





















// import 'dart:developer';

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:trackrx/hospital/SharedPrefencepatient.dart';

// class Registerpatient extends StatefulWidget {
 
//  Registerpatient({super.key});

//   @override
//   State<Registerpatient> createState() => _RegisterpatientState();
// }

// class _RegisterpatientState extends State<Registerpatient> {
//   TextEditingController EmailControl=TextEditingController();
//     TextEditingController PatienName=TextEditingController();
//   TextEditingController password=TextEditingController();
//   TextEditingController Age=TextEditingController();
//   TextEditingController Gender=TextEditingController();
//   final FirebaseAuth _firebaseAuth=FirebaseAuth.instance;


//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Center(
//             child: Text(
//           "Register",
//          style: GoogleFonts.poppins(fontSize: 30, color: Colors.white),
//         )),
//         backgroundColor: const Color.fromRGBO(117, 164, 136, 10.0),
//       ),
//       body: Padding(
//         padding:
//             const EdgeInsets.only(left: 40, right: 40, top: 100, bottom: 70),
//         child: Container(
//           //width: 300,
//           //height: 500,
//           decoration: BoxDecoration(
//               color: Colors.white, borderRadius: BorderRadius.circular(10)),
//           child: Padding(
//             padding: const EdgeInsets.all(8),
//             child: SingleChildScrollView(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Center(
//                     child: Text(
//                       "Register",
//                       style: GoogleFonts.jost(
//                           fontSize: 25, fontWeight: FontWeight.bold),
//                     ),
//                   ),
//                   //const SizedBox(height: 15),
//                   Padding(
//                     padding: const EdgeInsets.all(8),
//                     child: TextField(
//                       controller: EmailControl,
//                       decoration: InputDecoration(
//                           hintText: "Enter Email",
//                           hintStyle: const TextStyle(color: Colors.black26),
//                           border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(10),
//                               borderSide:
//                                   const BorderSide(color: Colors.black))),
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.all(8),
//                     child: TextField(
//                       controller: PatienName,
//                       decoration: InputDecoration(
//                           hintText: "Patient Name",
//                           hintStyle: const TextStyle(color: Colors.black26),
//                           border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(10),
//                               borderSide:
//                                   const BorderSide(color: Colors.black))),
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.all(8),
//                     child: TextField(
//                       controller: password,
//                       decoration: InputDecoration(
//                           hintText: "Password",
//                           hintStyle: const TextStyle(color: Colors.black26),
//                           border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(10),
//                               borderSide:
//                                   const BorderSide(color: Colors.black))),
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: TextField(
//                       controller: Age,
//                      // obscureText: hide,
//                       decoration: InputDecoration(
//                           hintText: "Age",
//                           hintStyle: const TextStyle(color: Colors.black26),
//                           border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(10),
//                               borderSide:
//                                   const BorderSide(color: Colors.black))),
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: TextField(
//                       controller: Gender,
//                      // obscureText: hide,
//                       decoration: InputDecoration(
//                           hintText: "Gender",
//                           hintStyle: const TextStyle(color: Colors.black26),
//                           border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(10),
//                               borderSide:
//                                   const BorderSide(color: Colors.black))),
//                     ),
//                   ),
//                   const SizedBox(
//                     height: 20,
//                   ),
//                   GestureDetector(
//                     onTap: () async{
//                       if(EmailControl.text.trim().isNotEmpty&& PatienName.text.trim().isNotEmpty&& password.text.trim().isNotEmpty && Age.text.trim().isNotEmpty && Gender.text.trim().isNotEmpty){

//                           try{
//                           UserCredential userCredential= await _firebaseAuth.createUserWithEmailAndPassword(
//                             email:EmailControl.text.trim(),
//                              password:password.text.trim());
//                              log("us:$userCredential");
//                              log("signup succeefully");

                          
//                           Map<String ,dynamic> data={
//                             "emailId":EmailControl.text.trim(),
//                             "Ppassword":password.text.trim(),
//                             "age":Age.text.trim(),
//                             "gender":Gender.text.trim(),
//                             "PatientName":PatienName.text.trim(),

//                           };
//                           FirebaseFirestore.instance.collection("user").doc(EmailControl.text.trim()).set(data);
//                           // await  Sharedprefencepatient.StoredPData(Pemail: userCredential.user!.email!, passwordpatient: password.text.trim(), PAge: Age.text.trim(), Pgender: Gender.text.trim(), ptype:"patient", patientName:PatienName.text.trim());
//                           } on FirebaseAuthException catch(error){

//                             log("ctach:$error");
//                           }
//                       }
//                       else{

//                         log("Is enter valid data");
//                       }
//                       Navigator.of(context).pop();
//                     },
//                     child: Container(
//                       height: 50,
//                       width: 350,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(10),
//                         color: const Color.fromRGBO(117, 164, 136, 0.8),
//                       ),
//                       child: const Center(
//                         child: Text(
//                           "Sign Up",
//                           style: TextStyle(
//                               fontSize: 23, fontWeight: FontWeight.w600),
//                         ),
//                       ),
//                     ),
//                   )
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }