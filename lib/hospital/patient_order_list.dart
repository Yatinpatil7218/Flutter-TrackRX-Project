import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:trackrx/AuthenticationPatient/SharedPrefencepatient.dart';
import 'package:trackrx/hospital/model_class/Particular_Patient_listmodel.dart';
import 'package:trackrx/hospital/model_class/assign_patinet_id.dart';
import 'package:trackrx/hospital/model_class/medicineassignlist.dart';

class PatientOrderList extends StatefulWidget {
  const PatientOrderList({super.key});

  @override
  State<PatientOrderList> createState() => _PatientOrderListState();
}

class _PatientOrderListState extends State<PatientOrderList> {


  List<ParticularPatientListmodel> PatientAssignMedicine=[];


  void initState(){
    super.initState();
  getAssignData();
  setState(() {
    
  });
  }



  Future<void> getAssignData()async {

      log("${AssignPatinetId.SelectedId}");
      log("${Sharedprefencepatient.Email}");
      
  DocumentSnapshot response = await FirebaseFirestore.instance
        .collection("AssignMedicine")
        .doc(AssignPatinetId.SelectedId)
        .get();

    // log("============${response['cartItems']}");
    // log("slelectid:======${AssignPatinetId.SelectedId}");

    for (int i = 0; i < response['cartItems'].length; i++) {
      // PatientAssignMedicine.add((
      //     MedicineURl: response['cartItems'][i]['MedicineURl'],
      //     MedicineName: response['cartItems'][i]['MedicineBName'],
      //     tablets: response['cartItems'][i]['Tablets'],
      //     Rs: response['cartItems'][i]['Rs'],
      //     Quantity: response['cartItems'][i]['Quantity'],
      //     Expiry: response['cartItems'][i]['Expiry']));
      PatientAssignMedicine.add(ParticularPatientListmodel(MedicineUrl: response['cartItems'][i]['MedicineURl'], MedicineName: response['cartItems'][i]['MedicineBName'], Rssss: response['cartItems'][i]['Rs'], expiry: response['cartItems'][i]['Expiry'], Quantity:response['cartItems'][i]['Quantity']));
}
setState(() {
  
});
  }

  Padding  patientListCart(int index){

    return Padding(
      padding: const EdgeInsets.only(left: 15,right: 15,bottom: 10),
      child: Slidable(
        endActionPane: const ActionPane(motion: const ScrollMotion(), children:[
          const SizedBox(
            width: 20,   
          ),
          Icon(Icons.delete,
          color: Colors.purple,
          size: 40,
          )
        ]),
        child: Material(
          elevation: 10, // Add elevation
          borderRadius: BorderRadius.circular(10), // Optional: Rounded corners
          shadowColor: Colors.grey,
          child: Container(
            padding: EdgeInsets.all(10),
          
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
          
              ),
              color:  Colors.white,
            ),
          
            child: Row(
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.grey
                    
          
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Image.network(PatientAssignMedicine[index].MedicineUrl,
                  fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
          
                Expanded(
                 child:   Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(PatientAssignMedicine[index].MedicineName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                      ),
                       
                      Text("Quantity:${PatientAssignMedicine[index].Quantity}",
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                      ),
                       
                       Text("Rs:${PatientAssignMedicine[index].Rssss}",
                      style:const  TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                      ),
          
                      Text("Expiry:${PatientAssignMedicine[index].expiry}",
                      style:const  TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                      ),
                      
                       
                    ],
                  ),
               )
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
        title: const Text("Assign medicine List",
        style: TextStyle(
          fontSize: 20,
          color: Colors.white,
          fontWeight: FontWeight.w700,
        ),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [

         Padding(
           padding: const EdgeInsets.all(15),
           child:TextField(
              decoration: InputDecoration(
                
                hintText: "Search Medicine",
                hintStyle:const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
         ),
         
          Expanded(
            child: ListView.builder(
              itemCount: PatientAssignMedicine.length,
              shrinkWrap: true,
              itemBuilder:(BuildContext context,int index){
                return patientListCart(index);
            
              } 
              
              ),
          ),
        ],
      ),
    );
  }
}