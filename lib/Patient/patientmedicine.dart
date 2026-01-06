import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:trackrx/Patient/modelclass/patient_assignmedicine_model.dart';
import 'package:trackrx/hospital/model_class/assign_patinet_id.dart';
import 'package:trackrx/hospital/model_class/medicineassignlist.dart';
//import 'package:trackrx/hospital/model_class/medicineassignlist.dart';

class Patientmedicine extends StatefulWidget {
  const 
  Patientmedicine({super.key});

  @override
  State<Patientmedicine> createState() => _PatientmedicineState();
}

class _PatientmedicineState extends State<Patientmedicine> {
  List<PatientAssignmedicineModel> assignMedicine = [];
  int PatientTotalAmount = 0;

  @override
  void initState() {
    super.initState();
    // Future.delayed(Duration(seconds: 0),()async{
    //  await getDataPatientdata();
    // });
    getDataPatientdata();
    setState(() {});
  }

  ////////updata data

  Future<void> UpDataData() async {
    log("UPDATE DATA");


    for (int i = 0; i < Medicineassignlist.selectedObject.length; i++) {

      log("IN Fo loop");
      log("med type: ${Medicineassignlist.selectedObject[i]['medicineType']}");
      String collectionName =
          Medicineassignlist.selectedObject[i]['medicineType'];

      log("MED ID: ${Medicineassignlist.selectedObject[i]['medicineId']}");
      DocumentSnapshot data = await FirebaseFirestore.instance
          .collection(collectionName)
          .doc(Medicineassignlist.selectedObject[i]['medicineId'])
          .get();

      log("Quant  ${data['quantity']}");
      log("sel obj q: ${Medicineassignlist.selectedObject[i]['Quantity']}");

      String updataQuantity =" ${int.parse(data['quantity']) -
          Medicineassignlist.selectedObject[i]['Quantity'] as int}";
      

      log("+++++++++++++:$updataQuantity");

      Map<String, dynamic> Data={
          'quantity':updataQuantity
      };

      await FirebaseFirestore.instance
          .collection(collectionName)
          .doc(Medicineassignlist.selectedObject[i]['medicineId']).update(Data);

      setState(() {});
    }
  }

  //////get The data to the Medicine /////////////////////////////

  Future<void> getDataPatientdata() async {
    log("Id :  ${AssignPatinetId.SelectedId}");
    DocumentSnapshot response = await FirebaseFirestore.instance
        .collection("AssignMedicine")
        .doc(AssignPatinetId.SelectedId)
        .get();

    log("============${response['cartItems']}");
    log("slelectid:======${AssignPatinetId.SelectedId}");

    for (int i = 0; i < response['cartItems'].length; i++) {
      assignMedicine.add(PatientAssignmedicineModel(
          MedicineURl: response['cartItems'][i]['MedicineURl'],
          MedicineName: response['cartItems'][i]['MedicineBName'],
          tablets: response['cartItems'][i]['Tablets'],
          Rs: response['cartItems'][i]['Rs'],
          Quantity: response['cartItems'][i]['Quantity'],
          Expiry: response['cartItems'][i]['Expiry']));

      log("+++++++++++++++++++++++++++++++++++:${response['cartItems'][i]['MedicineBName']}");
    }

    setState(() {});

    for (int i = 0; i < assignMedicine.length; i++) {
      PatientTotalAmount = int.parse("${assignMedicine[i].Quantity}") *
          (PatientTotalAmount + int.parse(assignMedicine[i].Rs));
      AssignPatinetId.TotalAmount = PatientTotalAmount;
      log("++++++++++++:${AssignPatinetId.TotalAmount}");
    }
  }

  ///// medicine cart

  Padding patientCard(int index) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Material(
        elevation: 10, // Add elevation
        borderRadius: BorderRadius.circular(10), // Optional: Rounded corners
        shadowColor: Colors.grey,
        child: Container(
          //margin: EdgeInsets.all(2),
          decoration: BoxDecoration(
            border: Border.all(),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                width: 100,
                height: 100,

                // color: Colors.yellow,
                child: Image.network(assignMedicine[index].MedicineURl),
              ),
              const SizedBox(
                width: 10,
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    assignMedicine[index].MedicineName,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    "Tablet:${assignMedicine[index].tablets}",
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    "Quantity:${assignMedicine[index].Quantity}",
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    "Rs:${assignMedicine[index].Rs}",
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    "Expiry:${assignMedicine[index].Expiry}",
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Sample data for demo purposes

    return Scaffold(
      appBar: AppBar(
        title: Text('Check Alternatives \n of Medicine '),
      ),
      body: Column(
        children: [
          Image.asset("assets/patient/pexels-alex-green-5699515.jpg",
              height: 200, fit: BoxFit.cover),
          const SizedBox(height: 20),
          const Text(
            "Check Alternatives \n of Medicine ",
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
                shrinkWrap: true,
                itemCount: assignMedicine.length,
                itemBuilder: (context, index) {
                  return patientCard(index);
                }),
          ),

          //  Spacer(),

          Row(children: [
            Container(
              width: 205,
              height: 50,
              color: Colors.white,
              child: Center(
                child: Text(
                  "Rs:$PatientTotalAmount",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
            Spacer(),
            GestureDetector(
              onTap: () async {
                await UpDataData();
              },
              child: Container(
                width: 205,
                height: 50,
                color: Colors.blue,
                child: const Center(
                  child: Text(
                    "Done",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),
          ]),
        ],
      ),
    );
  }
}
