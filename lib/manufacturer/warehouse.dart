import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:trackrx/manufacturer/model/stockmodel.dart';

class WareHouse extends StatefulWidget {
  //List<String> wList;
  const WareHouse({super.key /*required this.wList*/});

  @override
  State<WareHouse> createState() => _WareHouseState();
}

class _WareHouseState extends State<WareHouse> {
  ////////////////////////////////////////////////////////////////////////////////
  List mstockList = [];
//////////////////////////AVAILABLE STOCK LIST//////////////////////////////////////
  ///
  ///
  @override
  void initState() {
    log("were house");

    WhList();

    super.initState();
  }

  Future<void> WhList() async {
    try {
      QuerySnapshot response =
          await FirebaseFirestore.instance.collection("manufactureStock").get();

      mstockList.clear();

      for (int i = 0; i < response.docs.length; i++) {
        log("${response.docs[i]['medicenName']}");

        mstockList.add(
          MStockmodel(
              MediceName: response.docs[i]['medicenName'],
              Quantity: response.docs[i]['quantity'],
              Price: response.docs[i]['price'],
              ProductId: response.docs[i]['productId']),
        );
        print(mstockList);
      }
    } catch (e) {
      print("Error in Fetching Data: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Error in fetching data"),
        ),
      );
    }

    setState(() {});
  }

  final List<Map<String, dynamic>> stockData = [
    {
      'productId': 'P120',
      'availableQty': 50,
      'requiredQty': 100,
      'productionStart': true,
    },
    {
      'productId': 'P121',
      'availableQty': 20,
      'requiredQty': 30,
      'productionStart': false,
    },
    {
      'productId': 'P122',
      'availableQty': 20,
      'requiredQty': 30,
      'productionStart': false,
    },
    {
      'productId': 'P123',
      'availableQty': 20,
      'requiredQty': 30,
      'productionStart': false,
    },
  ];
//////////////////////////ORDER STOCK//////////////////////////////////////////////////
  final List<Map<String, dynamic>> orderData = [
    {
      'productId': 'P120',
      'status': true,
    },
    {
      'productId': 'P121',
      'status': false,
    },
  ];
///////////////////////////////////////////////////////////////////

//////////////////////////////////////////////////////////////////
  void showBottomSheet() {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20.0),
          child: Wrap(
            children: [
              Center(
                child: Text(
                  "Order Booked",
                  style: GoogleFonts.almarai(
                      fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child: Container(
                  decoration: BoxDecoration(
                      color: const Color.fromRGBO(0, 0, 0, 0.05),
                      borderRadius: BorderRadius.circular(10)),
                  child: Column(
                    //crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ListView.builder(
                        shrinkWrap: true,
                        itemCount: 4,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.only(
                                top: 10, left: 18, right: 18, bottom: 10),
                            child: Container(
                              width: MediaQuery.of(context).size.width,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Colors.white,
                              ),
                              child: const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Order(Manifacture) ID : ",
                                      style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w400),
                                    ),
                                    Text(
                                      "Product ID : ",
                                      style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w400),
                                    ),
                                    Text(
                                      "Quantity : ",
                                      /*{mstockList[index].Quantity}*/
                                      style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w400),
                                    ),
                                    Text(
                                      "Status : ",
                                      style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w400),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      )
                    ],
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
        return Container(
          height: 500,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Wrap(
              children: [
                Text(
                  "Available Stock",
                  style: GoogleFonts.almarai(
                      fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10.0),
                  child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child:
                          // Column(
                          //   mainAxisSize: MainAxisSize.min,
                          //   crossAxisAlignment: CrossAxisAlignment.start,
                          //   children: [
                          //     Container(
                          //       height: 50,
                          //       width: MediaQuery.of(context).size.width,
                          //       child: ListView.builder(
                          //           itemCount: 1,
                          //           itemBuilder: (BuildContext context, index) {
                          //             return const Row(
                          //               children: [
                          //                 Text(
                          //                   "Product Id",
                          //                   style: TextStyle(
                          //                       fontSize: 15,
                          //                       fontWeight: FontWeight.w600,
                          //                       color: Colors.black),
                          //                 ),
                          //                 SizedBox(
                          //                   width: 25,
                          //                 ),
                          //                 Text(
                          //                   "Available Order",
                          //                   style: TextStyle(
                          //                       fontSize: 15,
                          //                       fontWeight: FontWeight.w600,
                          //                       color: Colors.black),
                          //                 ),
                          //                 SizedBox(
                          //                   width: 25,
                          //                 ),
                          //                 Text(
                          //                   "Available Quantity",
                          //                   style: TextStyle(
                          //                       fontSize: 15,
                          //                       fontWeight: FontWeight.w600,
                          //                       color: Colors.black),
                          //                 ),
                          //                 SizedBox(
                          //                   width: 25,
                          //                 ),
                          //                 Text(
                          //                   "Production",
                          //                   style: TextStyle(
                          //                       fontSize: 15,
                          //                       fontWeight: FontWeight.w600,
                          //                       color: Colors.black),
                          //                 ),
                          //               ],
                          //             );
                          //           }),
                          //     ),
                          //     Container(
                          //       height: 400,
                          //       width: MediaQuery.of(context).size.width,
                          //       child: ListView.builder(
                          //           itemCount: mstockList.length,
                          //           itemBuilder: (BuildContext context, index) {
                          //             return Row(
                          //               children: [
                          //                 Column(
                          //                   children: [
                          //                     Text(mstockList[index].ProductId)
                          //                   ],
                          //                 ),
                          //                 SizedBox(
                          //                   width: 25,
                          //                 ),
                          //                 Column(
                          //                   children: [
                          //                     Text(mstockList[index].MediceName)
                          //                   ],
                          //                 ),
                          //               ],
                          //             );
                          //           }),
                          //     ),
                          //   ],
                          // )

                          DataTable(
                        columns: const [
                          DataColumn(label: Text('Product ID')),
                          DataColumn(label: Text('Available Quantity')),
                          DataColumn(label: Text('Required Quantity')),
                          DataColumn(label: Text('Production Needed')),
                        ],
                        rows: mstockList.map((stock) {
                          return DataRow(cells: [
                            DataCell(Text(stock.ProductId)),
                            DataCell(Text(stock.MediceName)), // Column 1
                            DataCell(Text(stock.Quantity)), // Column 2
                            DataCell(Text(stock.Price)), // Column 3
                            // DataCell(Text(
                            //     stock.ProductId.toString() ? 'Yes' : 'No')), // Column 4
                          ]);
                        }).toList(),
                      )),
                ),
              ],
            ),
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
              Center(
                child: Text(
                  "Start Production",
                  style: GoogleFonts.almarai(
                      fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10.0),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: const [
                        DataColumn(label: Text('Product ID')),
                        DataColumn(label: Text('Status')),
                        // DataColumn(label: Text('apply')),
                      ],
                      rows: mstockList.map((stock) {
                        return DataRow(cells: [
                          DataCell(Text(stock.ProductId)),
                          DataCell(Text(stock.status ? 'Yes' : 'No')),
                          // DataCell(ElevatedButton(
                          //     onPressed: () {
                          //       log("IDS:- ${stock}");
                          //       stock.remove(stock['productId']);
                          //       setState(() {});
                          //     },
                          //     child: Text("Apply"))),
                        ]);
                      }).toList(),
                    ),
                  )),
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

////////////////////////////////////////////////////////////////////////////////
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(232, 237, 250, 1),
      // appBar: AppBar(
      //   title: Text(
      //     "Manufacturer",
      //     style: GoogleFonts.aboreto(fontSize: 30, color: Colors.white),
      //   ),
      //   backgroundColor: const Color.fromRGBO(117, 164, 136, 1.0),
      //   centerTitle: true,
      // ),
      body: Stack(children: [
        SingleChildScrollView(
          child: Container(
            color: const Color.fromRGBO(0, 0, 0, 0.05),
            child: Padding(
              padding: const EdgeInsets.only(top: 120, left: 10, right: 10),
              child: Column(
                children: [
                  ////////////////////////////////////////////////////////////////////////////////////
                  GestureDetector(
                    onTap: () {
                      showBottomSheet();
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(top: 8, bottom: 15),
                      child: Container(
                        //height: 120,
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: const Color.fromRGBO(255, 255, 255, 1)),
                        child: Padding(
                          padding: const EdgeInsets.only(top: 15, bottom: 15),
                          child: Row(
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.only(left: 10, bottom: 25),
                                child: Container(
                                  height: 50,
                                  width: 50,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    color:
                                        const Color.fromRGBO(230, 239, 239, 1),
                                  ),
                                  child: const Icon(
                                    Icons.book_outlined,
                                    color: Color.fromRGBO(254, 170, 66, 0.80),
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
                                        "Order Book",
                                        style: GoogleFonts.almarai(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const Text(
                                        "How many order are come.",
                                        style: TextStyle(
                                            fontSize: 13,
                                            color:
                                                Color.fromRGBO(0, 0, 0, 0.8)),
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
                                                  BorderRadius.circular(3),
                                              color: const Color.fromRGBO(
                                                  232, 237, 250, 0.8)),
                                          child: Center(
                                            child: Text(
                                              "Learn More",
                                              style: GoogleFonts.jost(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w400,
                                                  color: const Color.fromRGBO(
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
                            color: const Color.fromRGBO(255, 255, 255, 1)),
                        child: Padding(
                          padding: const EdgeInsets.only(top: 15, bottom: 15),
                          child: Row(
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.only(left: 10, bottom: 40),
                                child: Container(
                                  height: 50,
                                  width: 50,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    color:
                                        const Color.fromRGBO(230, 239, 239, 1),
                                  ),
                                  child: const Icon(
                                    Icons.event_available,
                                    color: Color.fromRGBO(254, 170, 66, 0.80),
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
                                        "Available Stock",
                                        style: GoogleFonts.almarai(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const Text(
                                        "How many stock is available for selling.",
                                        style: TextStyle(
                                            fontSize: 13,
                                            color:
                                                Color.fromRGBO(0, 0, 0, 0.8)),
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
                                                  BorderRadius.circular(3),
                                              color: const Color.fromRGBO(
                                                  232, 237, 250, 0.8)),
                                          child: Center(
                                            child: Text(
                                              "Learn More",
                                              style: GoogleFonts.jost(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w400,
                                                  color: const Color.fromRGBO(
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
                            color: const Color.fromRGBO(255, 255, 255, 1)),
                        child: Padding(
                          padding: const EdgeInsets.only(top: 15, bottom: 15),
                          child: Row(
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.only(left: 10, bottom: 35),
                                child: Container(
                                  height: 50,
                                  width: 50,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    color:
                                        const Color.fromRGBO(230, 239, 239, 1),
                                  ),
                                  child: const Icon(
                                    Icons.production_quantity_limits_outlined,
                                    color: Color.fromRGBO(254, 170, 66, 0.80),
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
                                        "Order Stock",
                                        style: GoogleFonts.almarai(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const Text(
                                        "Kontya medicine samplyat(Production start).",
                                        style: TextStyle(
                                            fontSize: 13,
                                            color:
                                                Color.fromRGBO(0, 0, 0, 0.8)),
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
                                                  BorderRadius.circular(3),
                                              color: const Color.fromRGBO(
                                                  232, 237, 250, 0.8)),
                                          child: Center(
                                            child: Text(
                                              "Learn More",
                                              style: GoogleFonts.jost(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w400,
                                                  color: const Color.fromRGBO(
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
                            color: const Color.fromRGBO(255, 255, 255, 1)),
                        child: Padding(
                          padding: const EdgeInsets.only(top: 15, bottom: 15),
                          child: Row(
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.only(left: 10, bottom: 35),
                                child: Container(
                                  height: 50,
                                  width: 50,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    color:
                                        const Color.fromRGBO(230, 239, 239, 1),
                                  ),
                                  child: const Icon(
                                    Icons.payment,
                                    color: Color.fromRGBO(254, 170, 66, 0.80),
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
                                            color:
                                                Color.fromRGBO(0, 0, 0, 0.8)),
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
                                                  BorderRadius.circular(3),
                                              color: const Color.fromRGBO(
                                                  232, 237, 250, 0.8)),
                                          child: Center(
                                            child: Text(
                                              "Learn More",
                                              style: GoogleFonts.jost(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w400,
                                                  color: const Color.fromRGBO(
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

                  /////////////////////////////////////////////////////////////////////////////////

                  /////////////////////////////////////////////////////////////////////////////////
                ],
              ),
            ),
          ),
        ),
        Stack(
          children: [
            Container(
              height: 120,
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
                padding: const EdgeInsets.only(top: 50, left: 60),
                child: Text(
                  "Manufacturer",
                  style: GoogleFonts.aboreto(fontSize: 30, color: Colors.white),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: const Padding(
                padding: EdgeInsets.only(top: 30, left: 15),
                child: Icon(
                  Icons.keyboard_arrow_left_outlined,
                  size: 35,
                ),
              ),
            )
          ],
        ),
      ]),
    );
  }
}
