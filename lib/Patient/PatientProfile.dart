import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:trackrx/AuthenticationPatient/3typelogin.dart';
import 'package:trackrx/AuthenticationPatient/forgotpass.dart';
import 'package:trackrx/Patient/myprofile.dart';

import 'package:trackrx/Patient/vitalpages/datavital.dart';

import '../AuthenticationPatient/SharedPrefencepatient.dart';
import 'bottomnavigationbar.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State createState() => _ProfileState();
}

class _ProfileState extends State {
  void deleteUser(BuildContext context) async {
    User? user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      try {
        // Prompt the user for their password to re-authenticate
        TextEditingController passwordController = TextEditingController();

        showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: Text('Re-authenticate'),
              content: TextField(
                controller: passwordController,
                decoration: InputDecoration(labelText: 'Password'),
                obscureText: true,
              ),
              actions: <Widget>[
                TextButton(
                  onPressed: () async {
                    String password = passwordController.text;

                    try {
                      // Re-authenticate using the email and password
                      AuthCredential credential = EmailAuthProvider.credential(
                        email: user.email!,
                        password: password,
                      );

                      await user.reauthenticateWithCredential(credential);

                      // Now that the user is re-authenticated, delete the account
                      await user.delete();
                      Navigator.pop(context); // Close the dialog
                      print('User account deleted successfully!');
                    } catch (e) {
                      Navigator.pop(context); // Close the dialog
                      print(
                          'Error during re-authentication or account deletion: $e');
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: Text('Error'),
                            content: Text('Failed to delete account: $e'),
                            actions: <Widget>[
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: Text('OK'),
                              ),
                            ],
                          );
                        },
                      );
                    }
                    Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (context) => typeLoginui()));
                  },
                  child: Text('Confirm'),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pop(
                        context); // Close the dialog without doing anything
                  },
                  child: Text('Cancel'),
                ),
              ],
            );
          },
        );
      } catch (e) {
        print('Error: $e');
      }
    } else {
      print('No user is logged in.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 45.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                      child: const Icon(
                    Icons.account_circle,
                    color: Color.fromARGB(255, 37, 61, 179),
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
                        color: const Color.fromARGB(255, 37, 61, 179),
                      )),
                ),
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
                Navigator.of(context)
                    .push(MaterialPageRoute(builder: (context) {
                  return VitalsDataPage();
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
                        color: Color.fromARGB(255, 141, 148,
                            154), // Set the color of the underline
                        width: 1.0, // Set the thickness of the underline
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      Image.asset("assets/patient/heart.png"),
                      const SizedBox(
                        width: 10,
                      ),
                      const Text("Health Vitals"),
                    ],
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.of(context)
                    .push(MaterialPageRoute(builder: (context) {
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
                        color: Color.fromARGB(255, 141, 148,
                            154), // Set the color of the underline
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
                    Image.asset("assets/patient/profile2.png"),
                    const SizedBox(
                      width: 10,
                    ),
                    const Text("Family Members"),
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
                child: Row(
                  children: [
                    Image.asset("assets/patient/home.png"),
                    const SizedBox(
                      width: 10,
                    ),
                    const Text("Manage Address"),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: GestureDetector(
                onTap: () {
                  Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) => ForgotPassword()));
                },
                child: Container(
                  height: 50,
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: Color.fromARGB(255, 141, 148,
                            154), // Set the color of the underline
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
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: GestureDetector(
                onTap: () {
                  deleteUser(context);

                  setState(() {});
                },
                child: Container(
                  height: 50,
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: Color.fromARGB(255, 141, 148,
                            154), // Set the color of the underline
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
                          color: Color.fromARGB(255, 37, 61, 179),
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
                          color: Color.fromARGB(255, 37, 61, 179),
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
      ),
      bottomNavigationBar: BottomNavigationBarUI(),
    );
  }
}
