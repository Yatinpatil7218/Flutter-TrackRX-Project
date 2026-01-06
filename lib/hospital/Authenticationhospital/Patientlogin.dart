

// import 'dart:developer';

// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:trackrx/hospital/SharedPrefencepatient.dart';
// import 'package:trackrx/hospital/homepage.dart';
// import 'package:trackrx/hospital/Authenticationhospital/registerpatient.dart';

// class Patientlogin extends StatefulWidget {
//   String Type;
//    Patientlogin({super.key,required this.Type});

//   @override
//   State<Patientlogin> createState() => _PatientloginState();
// }

// class _PatientloginState extends State<Patientlogin> {
//   final FirebaseAuth _firebaseAuth =FirebaseAuth.instance;

// TextEditingController emailcontrol=TextEditingController();
// TextEditingController password=TextEditingController();
//   @override
//   Widget build(BuildContext context) {
//     return  Scaffold(
      
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           children: [
//               const SizedBox(
//                 height: 50,
//               ),

//               const Text("Login ",
//               style: TextStyle(
//                 fontSize: 20
//               ),
//               ),
//               const SizedBox(
//                 height: 30,
//               ),

            
//             TextField(
//               controller:emailcontrol,
//               decoration: const InputDecoration(
//                 border: OutlineInputBorder(),
//                 hintText: "Emailid"
//               ),
//             ),
//             const SizedBox(
//               height: 15,
//             ),
//             TextField(
//               controller:password,
//               decoration: const InputDecoration(
//                 border: OutlineInputBorder(),
//                 hintText: "password"
//               ),
//             ),
//               const SizedBox(
//               height: 15,
//             ),
//             GestureDetector(
//               onTap: ()async{
              
//                   if(emailcontrol.text.trim().isNotEmpty && password.text.trim().isNotEmpty){

//                     try{
//                  UserCredential userCredential= await _firebaseAuth.signInWithEmailAndPassword(email: emailcontrol.text.trim(), password: password.text.trim());
//                  log("In try");
//                  log("c2w:$userCredential");
                

//                  Sharedprefencepatient.StoredPData(ptype: "patient", Email:userCredential.user!.email!, isLogin: true);
//                  if( Sharedprefencepatient.ptype=="patient" &&  Sharedprefencepatient.isLogin!){

//                   Navigator.of(context).push(MaterialPageRoute(builder: (context){
//                     return Homepage();
//                   }));
//                  }
                
//                     } on FirebaseAuthException catch(error){
//                       log("Eroror is succesfully");
//                       log("error:$error");
//                     }
//                     emailcontrol.clear();
//                     password.clear();
//                   }
                  

//               },
//               child: Container(
//                 width: 80,
//                 height: 40,
//                 color: Colors.blue,
//                 child:const  Center(
//                   child: Text("login",
//                   style: TextStyle(
//                     color: Colors.white,
//                   ),
//                   ),
//                 ),
//               ),
//             ),
//             const SizedBox(
//               height: 20,
//             ),

//             GestureDetector(
//               onTap: (){
//                 Navigator.of(context).push(MaterialPageRoute(builder: (context){
//                   return Registerpatient();
//                 }));
//               },
//               child: Container(
//                 child: Text("Register"),
//               ),
//             )
//           ],
//         ),
//       )
      
//     );
//   }
// }