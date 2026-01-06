import 'dart:ffi';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:trackrx/manufacturer/Profilemanufacturer.dart';
import 'package:trackrx/manufacturer/animation/homemanifanimation.dart';
import 'package:trackrx/manufacturer/manufactureStock.dart';

import 'warehouse.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  ///////////////////////////////////////////////////////////////////////////////
  TextEditingController medicenameController = TextEditingController();
  TextEditingController productidcontroller = TextEditingController();
  TextEditingController manufacturedatecontroller = TextEditingController();
  TextEditingController expirydatecontroller = TextEditingController();
  TextEditingController pricecontroller = TextEditingController();
  TextEditingController quantitycontroller = TextEditingController();
  ////////////////////////////////////////////////////////////////////////////////
  TextEditingController categorycontoller = TextEditingController();
  List<String> droplist = <String>['One', 'Two', 'Three', 'Four'];
  String? dropvalue;
//////////////////////////////////////////////////////////////////////////////////////////////
  static const Duration duration = Duration(seconds: 1);
  static const Curve curve = Curves.fastOutSlowIn;

  /////////////////////////////////////////////////////////////////////////////
  // bool notification = false;
  // void notificationColor(notification) {
  //   Colors.amber;
  // }

  // final ImagePicker _imagePicker = ImagePicker();
//////////////////////////////////////////////////////////////////////////////////
  void showBottomSheet() {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20.0),
          child: Wrap(
            children: [
              Text(
                "Warehouse Management",
                style: GoogleFonts.almarai(
                    fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child: Text(
                  "Create a multiple warehouses and manage all of them from a single place effortlessly. You can also configure user-level restrictions for each warehouse to control who has access to your inventory.",
                  style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: const Color.fromRGBO(0, 0, 0, 0.7)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 8, right: 12, bottom: 20),
                child: Container(
                  height: 45,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all()),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        const Icon(Icons.content_copy_outlined),
                        Text(
                          "Learn how it works",
                          style: GoogleFonts.poppins(
                              fontSize: 15, fontWeight: FontWeight.w600),
                        ),
                        const Spacer(),
                        const Icon(Icons.arrow_forward_outlined),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

////////////////////////////////////////////////////////////////////////////////
  void showBottomSheet1() {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20.0),
          child: Wrap(
            children: [
              Text(
                "Sales Channels",
                style: GoogleFonts.almarai(
                    fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child: Text(
                  "Zoho Inventory supports native integrations with shopping carts and marketplaces like Zoho Commerce, Shopify, Amazon, eBay, and Etsy enabling you to manage your inventory more efficiently while selling from sales channels.",
                  style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: const Color.fromRGBO(0, 0, 0, 0.7)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 8, right: 12, bottom: 20),
                child: Container(
                  height: 45,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all()),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        const Icon(Icons.content_copy_outlined),
                        Text(
                          "Learn how it works",
                          style: GoogleFonts.poppins(
                              fontSize: 15, fontWeight: FontWeight.w600),
                        ),
                        const Spacer(),
                        const Icon(Icons.arrow_forward_outlined),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

/////////////////////////////////////////////////////////////////////////////
  void showBottomSheet2() {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20.0),
          child: Wrap(
            children: [
              Text(
                "Shipping Integrations",
                style: GoogleFonts.almarai(
                    fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child: Text(
                  "Integrate with shipping carriers, shipping aggregators and shipment trackers to deliver packages to your customers and monitor them every step of the way.",
                  style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: const Color.fromRGBO(0, 0, 0, 0.7)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 8, right: 12, bottom: 20),
                child: Container(
                  height: 45,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all()),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        const Icon(Icons.content_copy_outlined),
                        Text(
                          "Learn how it works",
                          style: GoogleFonts.poppins(
                              fontSize: 15, fontWeight: FontWeight.w600),
                        ),
                        const Spacer(),
                        const Icon(Icons.arrow_forward_outlined),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

/////////////////////////////////////////////////////////////////////////////////
  void showBottomSheet3() {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20.0),
          child: Wrap(
            children: [
              Text(
                "Online Payments",
                style: GoogleFonts.almarai(
                    fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child: Text(
                  "Receive payments from your customers and pay your bills online by integrating Zoho Inventory with popular payment gateways and banks.",
                  style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: const Color.fromRGBO(0, 0, 0, 0.7)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 8, right: 12, bottom: 20),
                child: Container(
                  height: 45,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all()),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        const Icon(Icons.content_copy_outlined),
                        Text(
                          "Learn how it works",
                          style: GoogleFonts.poppins(
                              fontSize: 15, fontWeight: FontWeight.w600),
                        ),
                        const Spacer(),
                        const Icon(Icons.arrow_forward_outlined),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

/////////////////////////////////////////////////////////////////////////////////
  void showBottomSheet4() {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20.0),
          child: Wrap(
            children: [
              Text(
                "Users & Roles",
                style: GoogleFonts.almarai(
                    fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child: Text(
                  "Invite users to your Zoho Inventory organization and choose the modules they have access to by configuring granular role-based permissions and assigning it to them.",
                  style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: const Color.fromRGBO(0, 0, 0, 0.7)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 8, right: 12, bottom: 20),
                child: Container(
                  height: 45,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all()),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        const Icon(Icons.content_copy_outlined),
                        Text(
                          "Learn how it works",
                          style: GoogleFonts.poppins(
                              fontSize: 15, fontWeight: FontWeight.w600),
                        ),
                        const Spacer(),
                        const Icon(Icons.arrow_forward_outlined),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

////////////////////////////////////////////////////////////////////////////////
  ///\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.only(top: 170),
                child: Container(
                  color: const Color.fromRGBO(0, 0, 0, 0.05),
                  child: Padding(
                    padding:
                        const EdgeInsets.only(top: 10, left: 10, right: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ////////////////////////////////////////////////////////////////////////////////////
                        ///\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => WareHouse()),
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(top: 8, bottom: 15),
                            child: Container(
                              //height: 120,
                              width: MediaQuery.of(context).size.width,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color:
                                      const Color.fromRGBO(255, 255, 255, 1)),
                              child: Padding(
                                padding:
                                    const EdgeInsets.only(top: 15, bottom: 15),
                                child: Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          left: 10, bottom: 25),
                                      child: Container(
                                        height: 50,
                                        width: 50,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(15),
                                          color: const Color.fromRGBO(
                                              230, 239, 239, 1),
                                        ),
                                        child: const Icon(
                                          Icons.home_filled,
                                          color: Color.fromRGBO(
                                              254, 170, 66, 0.80),
                                          size: 35,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                            left: 10, right: 10),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Warehouse Management",
                                              style: GoogleFonts.almarai(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            const Text(
                                              "Manage all your warehouses efficiently.",
                                              style: TextStyle(
                                                  fontSize: 13,
                                                  color: Color.fromRGBO(
                                                      0, 0, 0, 0.8)),
                                              // style: GoogleFonts.poppins(
                                              //     fontSize: 13,
                                              //     fontWeight: FontWeight.w500,
                                              //     color:
                                              //         const Color.fromRGBO(0, 0, 0, 0.7)),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 7, bottom: 8),
                                              child: Container(
                                                height: 20,
                                                width: 90,
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            3),
                                                    color: const Color.fromRGBO(
                                                        232, 237, 250, 0.8)),
                                                child: Center(
                                                  child: Text(
                                                    "Learn More",
                                                    style: GoogleFonts.jost(
                                                        fontSize: 15,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        color: const Color
                                                            .fromRGBO(
                                                            52, 111, 249, 1)),
                                                  ),
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        //////////////////////////////////////////////////////////////////////////////////////////////
                        GestureDetector(
                          onTap: () {
                            showBottomSheet1();
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 15),
                            child: Container(
                              //height: 120,
                              width: MediaQuery.of(context).size.width,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color:
                                      const Color.fromRGBO(255, 255, 255, 1)),
                              child: Padding(
                                padding:
                                    const EdgeInsets.only(top: 15, bottom: 15),
                                child: Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          left: 10, bottom: 40),
                                      child: Container(
                                        height: 50,
                                        width: 50,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(15),
                                          color: const Color.fromRGBO(
                                              230, 239, 239, 1),
                                        ),
                                        child: const Icon(
                                          Icons.store,
                                          color: Color.fromRGBO(
                                              254, 170, 66, 0.80),
                                          size: 35,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                            left: 10, right: 10),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Sales Channels",
                                              style: GoogleFonts.almarai(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            const Text(
                                              "Integrate with your preferred sales channels and keep orders in sync.",
                                              style: TextStyle(
                                                  fontSize: 13,
                                                  color: Color.fromRGBO(
                                                      0, 0, 0, 0.8)),
                                              // style: GoogleFonts.poppins(
                                              //     fontSize: 13,
                                              //     fontWeight: FontWeight.w500,
                                              //     color:
                                              //         const Color.fromRGBO(0, 0, 0, 0.7)),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 7, bottom: 8),
                                              child: Container(
                                                height: 20,
                                                width: 90,
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            3),
                                                    color: const Color.fromRGBO(
                                                        232, 237, 250, 0.8)),
                                                child: Center(
                                                  child: Text(
                                                    "Learn More",
                                                    style: GoogleFonts.jost(
                                                        fontSize: 15,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        color: const Color
                                                            .fromRGBO(
                                                            52, 111, 249, 1)),
                                                  ),
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        /////////////////////////////////////////////////////////////////////////////////
                        GestureDetector(
                          onTap: () {
                            showBottomSheet2();
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 15),
                            child: Container(
                              //height: 120,
                              width: MediaQuery.of(context).size.width,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color:
                                      const Color.fromRGBO(255, 255, 255, 1)),
                              child: Padding(
                                padding:
                                    const EdgeInsets.only(top: 15, bottom: 15),
                                child: Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          left: 10, bottom: 35),
                                      child: Container(
                                        height: 50,
                                        width: 50,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(15),
                                          color: const Color.fromRGBO(
                                              230, 239, 239, 1),
                                        ),
                                        child: const Icon(
                                          Icons.local_shipping,
                                          color: Color.fromRGBO(
                                              254, 170, 66, 0.80),
                                          size: 35,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                            left: 10, right: 10),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Shipping Integrations",
                                              style: GoogleFonts.almarai(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            const Text(
                                              "Ship and track your packages using popular shipping channels..",
                                              style: TextStyle(
                                                  fontSize: 13,
                                                  color: Color.fromRGBO(
                                                      0, 0, 0, 0.8)),
                                              // style: GoogleFonts.poppins(
                                              //     fontSize: 13,
                                              //     fontWeight: FontWeight.w500,
                                              //     color:
                                              //         const Color.fromRGBO(0, 0, 0, 0.7)),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 7, bottom: 8),
                                              child: Container(
                                                height: 20,
                                                width: 90,
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            3),
                                                    color: const Color.fromRGBO(
                                                        232, 237, 250, 0.8)),
                                                child: Center(
                                                  child: Text(
                                                    "Learn More",
                                                    style: GoogleFonts.jost(
                                                        fontSize: 15,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        color: const Color
                                                            .fromRGBO(
                                                            52, 111, 249, 1)),
                                                  ),
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        ////////////////////////////////////////////////////////////////////////////////
                        GestureDetector(
                          onTap: () {
                            showBottomSheet3();
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 15),
                            child: Container(
                              //height: 120,
                              width: MediaQuery.of(context).size.width,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color:
                                      const Color.fromRGBO(255, 255, 255, 1)),
                              child: Padding(
                                padding:
                                    const EdgeInsets.only(top: 15, bottom: 15),
                                child: Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          left: 10, bottom: 35),
                                      child: Container(
                                        height: 50,
                                        width: 50,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(15),
                                          color: const Color.fromRGBO(
                                              230, 239, 239, 1),
                                        ),
                                        child: const Icon(
                                          Icons.payment,
                                          color: Color.fromRGBO(
                                              254, 170, 66, 0.80),
                                          size: 35,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                            left: 10, right: 10),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Online Payments",
                                              style: GoogleFonts.almarai(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            const Text(
                                              "Integrate with payment gateways to make and receive payment online.",
                                              style: TextStyle(
                                                  fontSize: 13,
                                                  color: Color.fromRGBO(
                                                      0, 0, 0, 0.8)),
                                              // style: GoogleFonts.poppins(
                                              //     fontSize: 13,
                                              //     fontWeight: FontWeight.w500,
                                              //     color:
                                              //         const Color.fromRGBO(0, 0, 0, 0.7)),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 7, bottom: 8),
                                              child: Container(
                                                height: 20,
                                                width: 90,
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            3),
                                                    color: const Color.fromRGBO(
                                                        232, 237, 250, 0.8)),
                                                child: Center(
                                                  child: Text(
                                                    "Learn More",
                                                    style: GoogleFonts.jost(
                                                        fontSize: 15,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        color: const Color
                                                            .fromRGBO(
                                                            52, 111, 249, 1)),
                                                  ),
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        //////////////////////////////////////////////////////////////////////////////////
                        GestureDetector(
                          onTap: () {
                            showBottomSheet4();
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 15),
                            child: Container(
                              //height: 120,
                              width: MediaQuery.of(context).size.width,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color:
                                      const Color.fromRGBO(255, 255, 255, 1)),
                              child: Padding(
                                padding:
                                    const EdgeInsets.only(top: 15, bottom: 15),
                                child: Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          left: 10, bottom: 50),
                                      child: Container(
                                        height: 50,
                                        width: 50,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(15),
                                          color: const Color.fromRGBO(
                                              230, 239, 239, 1),
                                        ),
                                        child: const Icon(
                                          Icons.person,
                                          color: Color.fromRGBO(
                                              254, 170, 66, 0.80),
                                          size: 35,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                            left: 10, right: 10),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "User & Roles",
                                              style: GoogleFonts.almarai(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            const Text(
                                              "Add users to your organization and configure roles and permissions for them.",
                                              style: TextStyle(
                                                  fontSize: 13,
                                                  color: Color.fromRGBO(
                                                      0, 0, 0, 0.8)),
                                              // style: GoogleFonts.poppins(
                                              //     fontSize: 13,
                                              //     fontWeight: FontWeight.w500,
                                              //     color:
                                              //         const Color.fromRGBO(0, 0, 0, 0.7)),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 7, bottom: 8),
                                              child: Container(
                                                height: 20,
                                                width: 90,
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            3),
                                                    color: const Color.fromRGBO(
                                                        232, 237, 250, 0.8)),
                                                child: Center(
                                                  child: Text(
                                                    "Learn More",
                                                    style: GoogleFonts.jost(
                                                        fontSize: 15,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        color: const Color
                                                            .fromRGBO(
                                                            52, 111, 249, 1)),
                                                  ),
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        /////////////////////////////////////////////////////////////////////////////////
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => Manufacturestock()));
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 15),
                            child: Container(
                              //height: 120,
                              width: MediaQuery.of(context).size.width,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color:
                                      const Color.fromRGBO(255, 255, 255, 1)),
                              child: Padding(
                                padding:
                                    const EdgeInsets.only(top: 15, bottom: 20),
                                child: Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          left: 10, bottom: 20),
                                      child: Container(
                                        height: 50,
                                        width: 50,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(15),
                                          color: const Color.fromRGBO(
                                              230, 239, 239, 1),
                                        ),
                                        child: const Icon(
                                          Icons.add_task_sharp,
                                          color: Color.fromRGBO(
                                              254, 170, 66, 0.80),
                                          size: 35,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                            left: 10, right: 10),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Stock",
                                              style: GoogleFonts.almarai(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            const Text(
                                              "Add your medicne here.",
                                              style: TextStyle(
                                                  fontSize: 13,
                                                  color: Color.fromRGBO(
                                                      0, 0, 0, 0.8)),
                                              // style: GoogleFonts.poppins(
                                              //     fontSize: 13,
                                              //     fontWeight: FontWeight.w500,
                                              //     color:
                                              //         const Color.fromRGBO(0, 0, 0, 0.7)),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 7, bottom: 8),
                                              child: Container(
                                                height: 20,
                                                width: 90,
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            3),
                                                    color: const Color.fromRGBO(
                                                        232, 237, 250, 0.8)),
                                                child: Center(
                                                  child: Text(
                                                    "Learn More",
                                                    style: GoogleFonts.jost(
                                                        fontSize: 15,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        color: const Color
                                                            .fromRGBO(
                                                            52, 111, 249, 1)),
                                                  ),
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Stack(
              children: [
                Container(
                  height: 200,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white),
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                    //color: const Color.fromARGB(255, 223, 228, 250),
                    color: const Color.fromRGBO(117, 164, 136, 1.0),
                  ),
                  child: Padding(
                      padding: const EdgeInsets.only(
                        left: 15,
                        right: 15,
                        top: 30,
                        bottom: 10,
                      ),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: Text(
                              "Manufacturer",
                              style: GoogleFonts.aboreto(
                                fontSize: 30,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 30,
                          ),
                          TextField(
                            decoration: InputDecoration(
                              fillColor: Colors.white,
                              filled: true,
                              hintText: "Search for medicens",
                              hintStyle: TextStyle(
                                  color: Colors.black.withOpacity(0.4),
                                  fontSize: 17),
                              prefixIcon: const Icon(
                                Icons.search,
                                color: Color.fromARGB(255, 6, 79, 139),
                              ),
                              border: OutlineInputBorder(
                                borderSide:
                                    const BorderSide(color: Colors.black),
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                          ),
                        ],
                      )),
                ),
                Positioned(
                  right: 10,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => Profilemanufacturer()));
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(top: 36.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                              child: const Icon(
                            Icons.account_circle,
                            color: Color.fromARGB(255, 37, 61, 179),
                            size: 35,
                          )),
                        ],
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: const Padding(
                    padding: EdgeInsets.only(top: 38, left: 20),
                    child: Icon(
                      Icons.keyboard_arrow_left_outlined,
                      size: 35,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {},
                  child: Padding(
                    padding: const EdgeInsets.only(left: 350, top: 44),
                    child: Icon(
                      Icons.notification_add,
                      // color: notificationColor(),
                    ),
                  ),
                )
              ],
            ),
            const AnimatedAlignExample(
              duration: duration,
              //curve: curve,
            ),
          ],
        ),
      ),
    );
  }
}
