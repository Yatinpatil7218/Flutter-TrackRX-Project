import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:trackrx/AuthenticationPatient/hospital/1login_hospital.dart';
import 'package:trackrx/AuthenticationPatient/manufacturer/login_manufacture.dart';
import 'package:trackrx/AuthenticationPatient/patient/loginpageui.dart';

class typeLoginui extends StatefulWidget {
  const typeLoginui({super.key});

  @override
  State<typeLoginui> createState() => _typeLoginuiState();
}

class _typeLoginuiState extends State<typeLoginui> {
  @override
  Widget build(BuildContext context) {
    log("------------------------------------IN TYPE LOGIN UI----------------------------------");
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            const SizedBox(
              height: 20,
            ),
            Image.network(
                "https://tse2.mm.bing.net/th?id=OIP.GHgaKiq-VldXLUA3fwtnBgHaE7&pid=Api&P=0&h=180"),
            const Spacer(),
            const SizedBox(
              height: 50,
            ),
            const Text(
              "I Am",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            GestureDetector(
              onTap: () {
                Navigator.of(context)
                    .pushReplacement(MaterialPageRoute(builder: (context) {
                  return const manufacturerlogin();
                }));
              },
              child: Container(
                padding: const EdgeInsets.all(10),
                width: MediaQuery.of(context).size.width,
                height: 140,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient: const LinearGradient(colors: [
                      Color.fromRGBO(205, 197, 187, 0.039),
                      Colors.white,
                    ]),
                    border: Border.all()),
                child: Row(
                  children: [
                    const Text(
                      "Manufacture",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: Colors.blue,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      width: 100,
                      height: 140,
                      decoration: const BoxDecoration(),
                      clipBehavior: Clip.antiAlias,
                      child: Image.network(
                        "https://tse2.mm.bing.net/th?id=OIP.7YV4kkY2NBYAZPrzuekTHgHaHo&pid=Api&P=0&h=180",
                        fit: BoxFit.cover,
                      ),
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            GestureDetector(
              onTap: () {
                Navigator.of(context)
                    .pushReplacement(MaterialPageRoute(builder: (context) {
                  return const hospitallogin();
                }));
              },
              child: Container(
                padding: const EdgeInsets.all(10),
                width: MediaQuery.of(context).size.width,
                height: 140,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient: const LinearGradient(colors: [
                      Color.fromRGBO(205, 197, 187, 0.039),
                      Colors.white,
                    ]),
                    border: Border.all()),
                child: Row(
                  children: [
                    const Text(
                      "Hospital/Inventory",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: Colors.blue,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      width: 100,
                      height: 140,
                      decoration: const BoxDecoration(
                          // borderRadius: BorderRadius.circular(50),
                          // shape: BoxShape.circle
                          // boxShadow: [BoxShadow(color: Colors.grey, blurRadius:8)]
                          // color:Color.fromRGBO(205, 197, 187, 0.039),

                          ),
                      clipBehavior: Clip.antiAlias,
                      child: Image.network(
                        "https://tse1.mm.bing.net/th?id=OIP.6dx6XunK8RYFX-o1iu0B3AHaHS&pid=Api&P=0&h=180",
                        fit: BoxFit.cover,
                      ),
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            GestureDetector(
              onTap: () {
                Navigator.of(context)
                    .pushReplacement(MaterialPageRoute(builder: (context) {
                  return const Patientlogin();
                }));
              },
              child: Container(
                padding: const EdgeInsets.all(10),
                width: MediaQuery.of(context).size.width,
                height: 140,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient: const LinearGradient(colors: [
                      Color.fromRGBO(205, 197, 187, 0.039),
                      Colors.white,
                    ]),
                    border: Border.all()),
                child: Row(
                  children: [
                    const Text(
                      "Patient",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: Colors.blue,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      width: 100,
                      height: 140,
                      decoration: const BoxDecoration(
                          // borderRadius: BorderRadius.circular(50),
                          // shape: BoxShape.circle
                          // boxShadow: [BoxShadow(color: Colors.grey, blurRadius:8)]
                          // color:Color.fromRGBO(205, 197, 187, 0.039),

                          ),
                      clipBehavior: Clip.antiAlias,
                      child: Image.network(
                        "https://tse2.mm.bing.net/th?id=OIP.4HQYWHOkX0hJF0vLivAlsgHaHa&pid=Api&P=0&h=180",
                        fit: BoxFit.cover,
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
