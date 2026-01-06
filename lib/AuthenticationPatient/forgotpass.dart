import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:trackrx/Patient/widget/showalertbox.dart';

class ForgotPassword extends StatefulWidget {
  ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  TextEditingController EmailControl = TextEditingController();

  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  forgotpassword(String email) async {
    if (email == "") {
      uihelp.showalertbox(context, "Enter your email for reset Password");
    } else {
      FirebaseAuth.instance.sendPasswordResetEmail(email: email);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Center(
        child: Text(
          "Forgot PassWord",
          style: TextStyle(
              fontSize: 40, fontWeight: FontWeight.w700, color: Colors.blue),
        ),
      )),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: EmailControl,
              decoration: const InputDecoration(
                hintText: "Enter Your Email",
                hintStyle: TextStyle(color: Color.fromARGB(255, 118, 122, 118)),
                border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue)),
              ),
            ),
          ),
          Container(
              width: 200,
              child: ElevatedButton(
                onPressed: () {
                  forgotpassword(EmailControl.text.toString());
                  Navigator.of(context).pop(context);
                },
                child: const Text(
                  "RESET",
                  style: TextStyle(color: Colors.white),
                ),
                style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(Colors.blue)),
              )),
        ],
      ),
    );
  }
}
