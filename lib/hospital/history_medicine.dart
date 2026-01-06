
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:trackrx/hospital/model_class/History_model.dart';
import 'package:trackrx/hospital/model_class/assign_patinet_id.dart';

class HistoryMedicine extends StatefulWidget {
  const HistoryMedicine({super.key});

  @override
  State<HistoryMedicine> createState() => _HistoryMedicineState();
}

class _HistoryMedicineState extends State<HistoryMedicine> {

  List<HistoryModel> historList=[];

  List<dynamic> data=[];


  void initState(){
    super.initState();
    getHistroydata();
    setState(() {
      
    });
  }


  /// get History of Medicine O)f the Firebase
   Future<void> getHistroydata() async {
    log("Id :  ${AssignPatinetId.SelectedId}");
    DocumentSnapshot response = await FirebaseFirestore.instance
        .collection("AssignMedicine")
        .doc(AssignPatinetId.SelectedId)
        .get();

    log("============${response['cartItems']}");
    log("slelectid:======${AssignPatinetId.SelectedId}");

    for (int i = 0; i < response['cartItems'].length; i++) {
    historList.add(HistoryModel(MedicineName: response['cartItems'][i]['MedicineBName'] as String, Quantity: response['cartItems'][i]['Quantity'] as int ));
      log("+++++++++++++++++++++++++++++++++++:${response['cartItems'][i]['MedicineBName']}");
    }


    data.add("${AssignPatinetId.SelectedId}");
    log("++++++++++++++++++++++++++++++++++++++++++++${data.length}");

  

    setState(() {});

   
  }
///////////////////////////////////////////////////////////////////////////////



   Padding HistoryCart(int index){
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Material(
         elevation: 8.0, // Add elevation
          borderRadius: BorderRadius.circular(10), // Optional: Rounded corners
          shadowColor: Colors.grey, 
        child: Slidable(
          endActionPane:
            const ActionPane(motion: ScrollMotion(), children: [
          SizedBox(width: 20),
          Icon(Icons.delete, color: Colors.purple, size: 40),
        ]),
          child: Container(
            padding: EdgeInsets.all(10),
          
            decoration: BoxDecoration(
              border: Border.all(),
              borderRadius: BorderRadius.circular(5),
            ),
          
            child:  Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                 Text("Patient Id :${AssignPatinetId.SelectedId}",style:const  TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
                ),
                //Spacer(),
                ListView.builder(
                  itemCount: historList.length,
                      shrinkWrap: true,
                  itemBuilder: (context,index){
                  return   Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(" ${index+1}) :Medicine Name : ${historList[index].MedicineName}",style:const  TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),),
                      Text("Quantity:${historList[index].Quantity}",
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600
                      ),
                      ),
                    ],
                  );
                })
              ],
            ),
          ),
        ),
      ),
    );
   }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("History",
        style: TextStyle(
          fontSize: 25,
          fontWeight: FontWeight.w800,
          color: Colors.white,
          

        ),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
        
        
            ListView.builder(
              itemCount:data.length,
              shrinkWrap: true,
              itemBuilder:(context,index){
                return HistoryCart(index);
              } ),
          ],
        ),
      ),
    );
  }
}