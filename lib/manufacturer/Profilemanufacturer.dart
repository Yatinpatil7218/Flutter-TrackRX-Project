import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:trackrx/AuthenticationPatient/3typelogin.dart';
import 'package:trackrx/Patient/myprofile.dart';


import '../AuthenticationPatient/SharedPrefencepatient.dart';

class Profilemanufacturer extends StatefulWidget {
  const Profilemanufacturer({super.key});

  @override
  State createState() => _ProfilemanufacturerState();
}

class _ProfilemanufacturerState extends State {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 45.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                    child: const Icon(
                  Icons.account_circle,
                  color: const Color.fromRGBO(117, 164, 136, 1.0),
                  size: 100,
                )),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                  child: Text("Mayur Pawale",
                      style: GoogleFonts.quicksand(
                        fontSize: 25,
                        fontWeight: FontWeight.w900,
                        color: const Color.fromRGBO(117, 164, 136, 1.0),
                      ))),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              height: 50,
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: Color.fromARGB(
                        255, 141, 148, 154), // Set the color of the underline
                    width: 1.0, // Set the thickness of the underline
                  ),
                ),
              ),
              child: Row(
                children: [
                  Image.asset("assets/patient/pill.png"),
                  const SizedBox(
                    width: 10,
                  ),
                  const Text("My Orders"),
                ],
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (context) {
                return const Myprofile();
              }));
              setState(() {});
            },
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 50,
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: Color.fromARGB(
                          255, 141, 148, 154), // Set the color of the underline
                      width: 1.0, // Set the thickness of the underline
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    Image.asset("assets/patient/profile1.png"),
                    const SizedBox(
                      width: 10,
                    ),
                    const Text("My Profile"),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              height: 50,
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: Color.fromARGB(
                        255, 141, 148, 154), // Set the color of the underline
                    width: 1.0, // Set the thickness of the underline
                  ),
                ),
              ),
              child: Row(
                children: [
                  Image.asset("assets/patient/key.png"),
                  const SizedBox(
                    width: 10,
                  ),
                  const Text("Change Password"),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              height: 50,
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: Color.fromARGB(
                        255, 141, 148, 154), // Set the color of the underline
                    width: 1.0, // Set the thickness of the underline
                  ),
                ),
              ),
              child: const Padding(
                padding: EdgeInsets.only(left: 6),
                child: Row(
                  children: [
                    Icon(
                      Icons.delete,
                      color: const Color.fromRGBO(117, 164, 136, 1.0),
                      size: 23,
                    ),
                    SizedBox(
                      width: 14,
                    ),
                    Text("Delete Account"),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              height: 50,
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: Color.fromARGB(
                        255, 141, 148, 154), // Set the color of the underline
                    width: 1.0, // Set the thickness of the underline
                  ),
                ),
              ),
              child: GestureDetector(
                onTap: () {
                  Sharedprefencepatient.StoredPData(
                      ptype: "", Email: "", isLogin: false);
                  Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (context) => typeLoginui()));
                },
                child: const Padding(
                  padding: EdgeInsets.only(left: 6),
                  child: Row(
                    children: [
                      Icon(
                        Icons.logout,
                        color: const Color.fromRGBO(117, 164, 136, 1.0),
                        size: 23,
                      ),
                      SizedBox(
                        width: 18,
                      ),
                      Text("Log Out"),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Column(
            children: [
              Image.asset(
                "assets/patient/logo.png",
                // fit: BoxFit.fitHeight,
                height: 80,
                width: 130,
              ),
              Container(
                child: const Text("App Version 1.16",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: Color.fromARGB(255, 20, 20, 20),
                    )),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
