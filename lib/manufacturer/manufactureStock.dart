import 'dart:ffi';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:trackrx/manufacturer/model/stockmodel.dart';
import 'package:trackrx/manufacturer/showstock.dart';

class Manufacturestock extends StatefulWidget {
  Manufacturestock({super.key});

  @override
  State<Manufacturestock> createState() => _ManufacturestockState();
}

class _ManufacturestockState extends State<Manufacturestock> {
  //////////////////////////////////////////////////////////////
  List mstockList = [];

  void initState() {
    super.initState();
    WhList();
  }

  ///////////////////////////////////////////////////////////////
  Future<void> WhList() async {
    try {
      QuerySnapshot response =
          await FirebaseFirestore.instance.collection("manufactureStock").get();

      mstockList.clear();

      for (int i = 0; i < response.docs.length; i++) {
        print("${response.docs[i]['medicenName']}");
        print(response.docs.length);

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

  ////////////////////////////////////////////////////////////////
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
  ///////////////////////////////////////////////////////////////
  /////////////////////////////////////////////////////////////////////////
  // List<Map> mstock = [
  //   {
  //     "Medicen Name ": "Crossine",
  //     "Price": "20000",
  //     "Man.Date": "12nov",
  //     "Exp.Date": "24nov",
  //   },
  // ];

  ///////////////////////////////////////

  ////////////////////////////////////////
  // final ImagePicker _imagePicker = ImagePicker();

  // XFile? _selectedFile;

  // Future<void> uploadImage({required String filename}) async {
  //   print("Add Image TO FIREBASE");
  //   FirebaseStorage.instance.ref().child(filename).putFile(
  //         File(_selectedFile!.path),
  //       );
  // }

  // Future<String> downloadImageURL({required String fileName}) {
  //   print("GET URL TO FIREBASE");
  //   String url =
  //       FirebaseStorage.instance.ref().child(fileName).getDownloadURL();
  //   print("UPLOAD URL : $url");
  //   return url;
  // }

  // Map<String,dynamic> data = {
  //   'profilePic' : url,
  //   "Medicen Name" : medicenameController.text.trim();
  // }

  ///\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\

  void showBottomSheetAddMedicen() {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
              left: 20,
              right: 20,
              top: 20),
          child: StatefulBuilder(
            builder: (context, setState) {
              return SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Center(
                      child: Text(
                        "Medicens",
                        style: GoogleFonts.almarai(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Column(
                      children: [
                        Center(
                          child: Container(
                            height: 100,
                            width: 100,
                            decoration: BoxDecoration(
                              border: Border.all(),
                              borderRadius: BorderRadius.circular(20),
                              color: const Color.fromRGBO(0, 0, 0, 0.05),
                            ),
                            child: Image.network(
                                "https://tse3.mm.bing.net/th?id=OIP.yMwBzPZYU2G0rAdrr8D2ogHaHD&pid=Api&P=0&h=220"),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: TextField(
                            controller: medicenameController,
                            decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                labelText: "Name of Medicen"),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: TextField(
                            controller: productidcontroller,
                            decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                labelText: "Product ID"),
                          ),
                        ),
                        ////////////////////////////////////////////////////////
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: TextField(
                              controller: manufacturedatecontroller,
                              decoration: InputDecoration(
                                  suffixIcon:
                                      const Icon(Icons.calendar_month_outlined),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10.0),
                                  ),
                                  labelText: "Manifacture Date"),
                              onTap: () async {
                                DateTime? mpickedate = await showDatePicker(
                                  context: context,
                                  firstDate: DateTime(2024),
                                  lastDate: DateTime(2025),
                                );
                                String formattedDate =
                                    DateFormat.yMMMd().format(mpickedate!);
                                setState(
                                  () {
                                    manufacturedatecontroller.text =
                                        formattedDate;
                                  },
                                );
                              }),
                        ),
                        ///////////////////////////////////////////////////////
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: TextField(
                            controller: expirydatecontroller,
                            decoration: InputDecoration(
                                suffixIcon:
                                    const Icon(Icons.calendar_month_outlined),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                labelText: "Expiry Date"),
                            onTap: () async {
                              DateTime? epickedate = await showDatePicker(
                                context: context,
                                firstDate: DateTime(2024),
                                lastDate: DateTime(2025),
                              );
                              String eformatedate =
                                  DateFormat.yMMMd().format(epickedate!);
                              setState(
                                () {
                                  expirydatecontroller.text = eformatedate;
                                },
                              );
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: TextField(
                            controller: pricecontroller,
                            decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                labelText: "Price"),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: TextField(
                            controller: quantitycontroller,
                            decoration: InputDecoration(
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                    color: Colors.grey, width: 1.0),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                    color: Colors.blue, width: 2.0),
                              ),
                              labelText: 'Quantity',
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: TextField(
                            controller: categorycontoller,
                            decoration: InputDecoration(
                              suffixIcon: DropdownButton<String>(
                                value: dropvalue,
                                items: droplist
                                    .map((String value) =>
                                        DropdownMenuItem<String>(
                                          value: value,
                                          child: Text(value),
                                        ))
                                    .toList(),
                                onChanged: (String? newValue) {
                                  setState(() {
                                    dropvalue = newValue;
                                    categorycontoller.text = dropvalue!;
                                  });
                                },
                                icon: const Icon(Icons
                                    .arrow_drop_down), // Customize the dropdown icon
                                underline:
                                    Container(), // Removes the default underline
                                hint: const Text("Select"),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                    color: Colors.grey, width: 1.0),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                    color: Colors.blue, width: 2.0),
                              ),
                              labelText: 'Category',
                            ),
                          ),
                        ),
                      ],
                    ),
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 10, bottom: 15),
                        child: GestureDetector(
                          onTap: () async {
                            if (medicenameController.text.trim().isNotEmpty &&
                                productidcontroller.text.trim().isNotEmpty &&
                                manufacturedatecontroller.text
                                    .trim()
                                    .isNotEmpty &&
                                expirydatecontroller.text.trim().isNotEmpty &&
                                pricecontroller.text.trim().isNotEmpty &&
                                quantitycontroller.text.trim().isNotEmpty &&
                                categorycontoller.text.trim().isNotEmpty) {
                              Map<String, dynamic> stockdata = {
                                "medicenName": medicenameController.text.trim(),
                                "productId": productidcontroller.text.trim(),
                                "mdate": manufacturedatecontroller.text.trim(),
                                "edate": expirydatecontroller.text.trim(),
                                "price": pricecontroller.text.trim(),
                                "quantity": quantitycontroller.text.trim(),
                                "category": categorycontoller.text.trim(),
                              };

                              FirebaseFirestore.instance
                                  .collection("manufactureStock")
                                  .add(stockdata);

                              // QuerySnapshot response = await FirebaseFirestore
                              //     .instance
                              //     .collection("manufactureStock")
                              //     .get();

                              medicenameController.clear();
                              productidcontroller.clear();
                              manufacturedatecontroller.clear();
                              expirydatecontroller.clear();
                              pricecontroller.clear();
                              quantitycontroller.clear();
                              categorycontoller.clear();

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    "Data Added Successfully",
                                    style: TextStyle(
                                        color: Colors.cyanAccent,
                                        fontSize: 15,
                                        fontWeight: FontWeight.w400),
                                  ),
                                ),
                              );

                              Navigator.pop(context);

                              // for (int i = 0; i < response.docs.length; i++) {
                              //   print("${response.docs[i]['medicename']}");

                              //   mstockList.add(
                              //     MStock(
                              //       MediceName: response.docs[i]['medicenName'],
                              //       Quantity: response.docs[i]['quantity'],
                              //       Price: response.docs[i]['price'],
                              //     ),
                              //   );
                              // }
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Invalid Data"),
                                ),
                              );
                            }

                            ////////////////GET DATA/////////////////////////////

                            // try {
                            //   QuerySnapshot response = await FirebaseFirestore
                            //       .instance
                            //       .collection("manufactureStock")
                            //       .get();

                            //   mstockList.clear();

                            //   for (int i = 0; i < response.docs.length; i++) {
                            //     print("${response.docs[i]['medicenName']}");
                            //     print(response.docs.length);

                            //     mstockList.add(
                            //       MStockmodel(
                            //           MediceName: response.docs[i]
                            //               ['medicenName'],
                            //           Quantity: response.docs[i]['quantity'],
                            //           Price: response.docs[i]['price'],
                            //           ProductId: response.docs[i]['productId']),
                            //     );
                            //     print(mstockList);
                            //   }
                            // } catch (e) {
                            //   print("Error in Fetching Data: $e");
                            //   ScaffoldMessenger.of(context).showSnackBar(
                            //     const SnackBar(
                            //       content: Text("Error in fetching data"),
                            //     ),
                            //   );
                            // }
                            // if (mounted) {
                            //   setState(() {
                            //     // Your state update logic here
                            //   });
                            // }
                            ////////////////////////////////////////////////////
                          },
                          child: Container(
                            height: 45,
                            //width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all()),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                "Add Medicen",
                                style: GoogleFonts.poppins(
                                    fontSize: 15, fontWeight: FontWeight.w600),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  ///////////////////////ON MANISTOCK CONTAINER CLICK///////////////////////////
  void showBottomSheetAvailableStock() {
    showModalBottomSheet(
        //isScrollControlled:true,
        context: context,
        builder: (context) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: StatefulBuilder(
              builder: (context, setState) {
                return SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: Container(
                              clipBehavior: Clip.antiAlias,
                              height: 200,
                              width: 200,
                              decoration: BoxDecoration(
                                //border: Border.all(),
                                borderRadius: BorderRadius.circular(120),
                                // shape: BoxShape.circle),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(18.0),
                                child: Image.network(
                                    "https://tse3.mm.bing.net/th?id=OIP.yMwBzPZYU2G0rAdrr8D2ogHaHD&pid=Api&P=0&h=220"),
                              ),
                            ),
                          ),
                          const Text(
                            "Medicen Name :",
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w500),
                          ),
                          const Text(
                            "Product Id :",
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w500),
                          ),
                          const Text(
                            "Price :",
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w500),
                          ),
                          const Text(
                            "Quantity :",
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w500),
                          ),
                          const Text(
                            "Manifacture Date :",
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w500),
                          ),
                          const Text(
                            "Expiry Date :",
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        });
  }
  ////////////////////////////////////////////////////////////////////////////

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 160,
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
              color: const Color.fromRGBO(117, 164, 136, 1.0),
            ),
            child: Padding(
              padding: const EdgeInsets.only(
                left: 15,
                right: 15,
                top: 30,
                //bottom: 10,
              ),
              child: Stack(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding:
                            const EdgeInsets.only(top: 6, left: 40, bottom: 10),
                        child: Text(
                          "ManufacturerStock",
                          style: GoogleFonts.poppins(
                            fontSize: 30,
                            color: Colors.white,
                          ),
                        ),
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
                            borderSide: const BorderSide(color: Colors.black),
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: const Icon(
                        Icons.keyboard_arrow_left_outlined,
                        size: 30,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.vertical,
              shrinkWrap: true,
              itemCount: mstockList.length,
              itemBuilder: (context, index) {
                return Expanded(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                            bottom: 15, left: 15, right: 15),
                        child: GestureDetector(
                          onTap: () {
                            showBottomSheetAvailableStock();
                          },
                          child: Expanded(
                            child: Container(
                              height: 100,
                              width: MediaQuery.of(context).size.width,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: const Color.fromARGB(255, 208, 212, 165),
                              ),
                              child: Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        top: 5, bottom: 5),
                                    child: Container(
                                      height: 130,
                                      width: 130,
                                      decoration: const BoxDecoration(
                                        //borderRadius: BorderRadius.circular(200),
                                        shape: BoxShape.circle,
                                        color: Colors.white,
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(18.0),
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(50),
                                          child: Image.network(
                                              "https://tse3.mm.bing.net/th?id=OIP.yMwBzPZYU2G0rAdrr8D2ogHaHD&pid=Api&P=0&h=220"),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(top: 15),
                                        child: Text(
                                          "Medicen Name : ${mstockList[index].MediceName}",
                                          style: const TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w500),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(),
                                        child: Text(
                                          "Quantity : ${mstockList[index].Quantity}",
                                          style: const TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w500),
                                        ),
                                      ),
                                      Text(
                                        "Price : ${mstockList[index].Price}",
                                        style: const TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      )
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showBottomSheetAddMedicen();
        },
        child: const Icon(Icons.add_outlined),
      ),
    );
  }
}
