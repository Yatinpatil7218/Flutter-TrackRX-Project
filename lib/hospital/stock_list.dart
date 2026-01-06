import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:trackrx/hospital/model_class/Alertlist_model.dart';
import 'package:trackrx/hospital/model_class/stockList_model.dart';

class StockList extends StatefulWidget {
  const StockList({super.key});
  @override
  State createState() => _StockListState();
}

class _StockListState extends State {
  List<StocklistModel> stockList = [];
  int alertQuantity = 30;

  List<String> Categorylist = [
    "CardiacMedicine",
    "HighCholestrol",
    "Hypertension",
    "Osteoarthritis",
    "PainManagement"
      "EyeMedicine",
      "AntiboticsMedicine",
      
  ];

  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 0), () async {
      await getStocklist();
    });
  }

  /////////////////////////getStocklist/////////////////////////////////////

  Future<void> getStocklist() async {
    for (int i = 0; i < Categorylist.length; i++) {
      log("_____________________________________________________:${Categorylist[i]}");

      QuerySnapshot response =
          await FirebaseFirestore.instance.collection(Categorylist[i]).get();
      for (int j = 0; j < response.docs.length; j++) {
        log(" Rs :${response.docs[j]['Rs']}");
        log("================${int.parse(response.docs[j]['quantity'])}");
        if (int.parse(response.docs[j]['quantity']) < alertQuantity) {
          stockList.add(StocklistModel(
              MedicineUrl: response.docs[j]['medicineUrl'] as String,
              MedicineName: response.docs[j]['medicineName'] as String,
              Rssss: response.docs[j]['Rs'] as String,
              expiry: response.docs[j]['expiry'] as String,
              Quantity: int.parse(response.docs[j]['quantity']),
              alert: true));

      /////// alert  medicine Name added 
             // AlertlistModel.AlertData.add(response.docs[j]['medicineName']);
              
          log("In if condition");
              log("bool ::::::::${stockList[j].alert}");
        }else{
        stockList.add(
          StocklistModel(
              MedicineUrl: response.docs[j]['medicineUrl'] as String,
              MedicineName: response.docs[j]['medicineName'] as String,
              Rssss: response.docs[j]['Rs'] as String,
              expiry: response.docs[j]['expiry'] as String,
              Quantity: int.parse(response.docs[j]['quantity'] )),

        );
        log("In else condition");
                      log("bool ::::::::${stockList[j].alert}");


        }
        log("added");
      }
    }

    setState(() {});
  }

  /////StockCart ///////////////////////////
  Padding stockCart(int index) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Material(
        elevation: 10, // Add elevation
        borderRadius: BorderRadius.circular(10), // Optional: Rounded corners
        shadowColor: Colors.grey,
        child: Container(
          // margin: EdgeInsets.all(5),
          padding: EdgeInsets.all(5),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: Colors.grey,
              )),

          child: Row(
            children: [
              Column(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                      10,
                    )),

                    // clipBehavior: Clip.antiAlias,

                    child: Image.network(
                      stockList[index].MedicineUrl,
                      fit: BoxFit.cover,
                    ),
                  ),

                  (stockList[index].alert) ?
                  Container(
                    width: 120,
                    height: 30,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.red),
                        color: Colors.red),
                    child: const Center(
                      child: Text(
                        "Alert Out of Stock",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ):Text(""),
                ],
              ),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      stockList[index].MedicineName,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    // const SizedBox(
                    //   height: 5,
                    // ),
                    Text(
                      "Rs:\$${stockList[index].Rssss}",
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),

                    Text(
                      "Expiry:${stockList[index].expiry}",
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                    //Spacer(),
                    Row(
                      children: [
                        Spacer(),
                        const Text(
                          "Avilable :",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(
                          width: 5,
                        ),
                        Text(
                          "${stockList[index].Quantity} /100",
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        )
                      ],
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Stock List",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w900,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            const TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Search Product",
                hintStyle: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                  fontWeight: FontWeight.w700,
                ),
                suffixIcon: Icon(Icons.search),
              ),
            ),
            Expanded(
              child: ListView.builder(
                  itemCount: stockList.length,
                  shrinkWrap: true,
                  itemBuilder: (BuildContext context, int index) {
                    return stockCart(index);
                  }),
            )
          ],
        ),
      ),
    );
  }
}
