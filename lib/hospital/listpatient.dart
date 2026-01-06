import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:image_picker/image_picker.dart';
import 'package:trackrx/hospital/model_class/assign_patinet_id.dart';
import 'package:trackrx/hospital/model_class/patient_model.dart';
import 'package:trackrx/hospital/patient_order_list.dart';
import 'package:trackrx/hospital/productcategory.dart';

class Listpatient extends StatefulWidget {
  const Listpatient({super.key});

  @override
  State<Listpatient> createState() => _cartState();
}

// class _cartState extends State<Listpatient> {
//   bool x = false;
//   int num = 0;

//   //static  String? selectId;

//   List<PatientModel> patientlist = [];

//   /////////////////initstate()////////
//   void initState() {
//     super.initState();
//     getData();
//   }

//   // get the patient list from the firebase

//   Future<void> getData() async {
//     QuerySnapshot response =
//         await FirebaseFirestore.instance.collection("user").get();

//     log("respose :$response");

//     for (int i = 0; i < response.docs.length; i++) {
//       patientlist.add(
//         PatientModel(
//           PatientName: response.docs[i]['PatientName'],
//           PEmailId: response.docs[i]['emailId'],
//           PatientAge: response.docs[i]['age'],
//           patientURl: response.docs[i]['imageurl'],
//           Pid: response.docs[i].id,
//         ),
//       );
//     }
//     setState(() {});
//   }

//   Padding patientList(int Index) {
//     return Padding(
//       padding: const EdgeInsets.all(10),
//       child: Slidable(
//         endActionPane:
//             const ActionPane(motion: const ScrollMotion(), children: [
//           const SizedBox(
//             width: 20,
//           ),
//           Icon(
//             Icons.delete,
//             color: Colors.purple,
//             size: 40,
//           ),
//         ]),
//         child: Material(
//           elevation: 10, // Add elevation
//           borderRadius: BorderRadius.circular(10), // Optional: Rounded corners
//           shadowColor: Colors.grey,
//           child: Container(
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(10),
//               color: colors[Index % colors.length],
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Column(
//                 children: [
//                   Row(
//                     children: [
//                       Spacer(),
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.of(context).push(
//                             MaterialPageRoute(builder: (context) {
//                               return const PatientOrderList();
//                             }),
//                           );
//                         },
//                         child: Container(
//                           width: 70,
//                           height: 30,
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(5),
//                             color: const Color.fromRGBO(129, 121, 88, 92),
//                           ),
//                           child: const Center(
//                             child: const Text(
//                               "View All",
//                               style: TextStyle(
//                                 fontSize: 15,
//                                 fontWeight: FontWeight.w600,
//                                 color: Colors.white,
//                               ),
//                             ),
//                           ),
//                         ),
//                       )
//                     ],
//                   ),
//                   Row(
//                     children: [
//                       Container(
//                         padding: const EdgeInsets.all(6),
//                         height: 100,
//                         width: 100,
//                         clipBehavior: Clip.antiAlias,
//                         decoration: BoxDecoration(
//                             // color: Colors.white,
//                             borderRadius: BorderRadius.circular(10)),
//                         child: Image.network(
//                           patientlist[Index].patientURl,
//                           fit: BoxFit.cover,
//                         ),
//                       ),
//                       const SizedBox(
//                         width: 10,
//                       ),
//                       Expanded(
//                         child: Padding(
//                           padding: const EdgeInsets.only(left: 10),
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 "Name:${patientlist[Index].PatientName}",
//                                 style: const TextStyle(
//                                     fontSize: 16, fontWeight: FontWeight.w600),
//                               ),
//                               Text(
//                                 "Age:${patientlist[Index].PatientAge}",
//                                 style: const TextStyle(
//                                     fontSize: 14,
//                                     fontWeight: FontWeight.w500,
//                                     color: Color.fromRGBO(84, 84, 84, 1)),
//                               )
//                             ],
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   /////////////////////ID
//                   Padding(
//                     padding: const EdgeInsets.only(
//                       left: 8.0,
//                       bottom: 8.0,
//                     ),
//                     child: Row(
//                       children: [
//                         Text(
//                           "Id:${patientlist[Index].Pid}",
//                           style: const TextStyle(
//                               fontWeight: FontWeight.w500, fontSize: 12),
//                         ),
//                         const Spacer(),

//                         ///////////////////////Assign medicine
//                         GestureDetector(
//                           onTap: () {
//                             // num++;
//                             AssignPatinetId.SelectedId = patientlist[Index].Pid;
//                             Navigator.of(context)
//                                 .push(MaterialPageRoute(builder: (context) {
//                               return const Productcategory();
//                             }));
//                           },
//                           child: Container(
//                             width: 120,
//                             height: 40,
//                             decoration: BoxDecoration(
//                               color: const Color.fromRGBO(26, 43, 105, 1),
//                               borderRadius: BorderRadius.circular(10),
//                             ),
//                             child: const Center(
//                               child: Text(
//                                 "Assign Medicine",
//                                 style: TextStyle(
//                                     color: Colors.white, fontSize: 13),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   )
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Future<File?> pickImageFromGallery() async {
//     final ImagePicker picker = ImagePicker();

//     // Pick an image
//     final pickedFile = await picker.pickImage(source: ImageSource.gallery);

//     if (pickedFile != null) {
//       return File(pickedFile.path); // Return the selected image file
//     } else {
//       return null; // Return null if no image was picked
//     }
//   }

//   List<Color> colors = <Color>[
//     Color.fromRGBO(250, 232, 232, 1),
//     const Color.fromRGBO(232, 237, 250, 1),
//     const Color.fromRGBO(250, 249, 232, 1),
//     const Color.fromRGBO(250, 232, 250, 1),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Patients List"),
//         bottom: PreferredSize(
//           preferredSize: const Size.fromHeight(4.0), // Height of the underline
//           child: Container(
//             color: const Color.fromARGB(
//                 255, 143, 148, 150), // Color of the underline
//             height: 2.0, // Thickness of the underline
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         scrollDirection: Axis.vertical,
//         child: Column(
//           children: [
//             const TextField(
//               decoration: InputDecoration(
//                 hintText: "Search for Patients",
//                 hintStyle: TextStyle(
//                     color: Color.fromARGB(255, 80, 129, 175),
//                     fontWeight: FontWeight.w200),
//                 filled: true,
//                 fillColor: Color.fromARGB(255, 229, 238, 245),
//                 border: OutlineInputBorder(
//                   borderSide: BorderSide.none,
//                   borderRadius: BorderRadius.all(
//                     Radius.circular(10),
//                   ),
//                 ),
//                 prefixIcon: Icon(Icons.search),
//               ),
//             ),
//             const SizedBox(
//               height: 10,
//             ),
//             ListView.builder(
//                 physics: const ScrollPhysics(),
//                 shrinkWrap: true,
//                 scrollDirection: Axis.vertical,
//                 itemCount: patientlist.length,
//                 itemBuilder: (BuildContext context, int Index) {
//                   return patientList(Index);
//                 }),
//           ],
//         ),
//       ),
//     );
//   }
// }
class _cartState extends State<Listpatient> {
  bool x = false;
  int num = 0;
  String searchQuery = ""; // Add a variable to hold the search query
  List<PatientModel> patientlist = [];
  List<PatientModel> filteredPatientList = []; // Filtered list for display

  @override
  void initState() {
    super.initState();
    getData();
  }

  Future<void> getData() async {
    QuerySnapshot response =
        await FirebaseFirestore.instance.collection("user").get();

    log("respose :$response");

    for (int i = 0; i < response.docs.length; i++) {
      patientlist.add(
        PatientModel(
          PatientName: response.docs[i]['name'],
          PEmailId: response.docs[i]['email'],
          PatientAge: response.docs[i]['age'],
          patientURl: response.docs[i]['imageUrl'],
          Pid: response.docs[i].id,
        ),
      );
    }

    // Initially, the filtered list is the same as the full list
    filteredPatientList = List.from(patientlist);
    setState(() {});
  }

  void updateSearchQuery(String query) {
    setState(() {
      searchQuery = query.toLowerCase(); // Convert query to lowercase
      filteredPatientList = patientlist
          .where((patient) =>
              patient.PatientName.toLowerCase().contains(searchQuery))
          .toList(); // Filter based on name
    });
  }

  Padding patientList(int Index) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Slidable(
        endActionPane:
            const ActionPane(motion: ScrollMotion(), children: [
          SizedBox(width: 20),
          Icon(Icons.delete, color: Colors.purple, size: 40),
        ]),
        child: Material(
          elevation: 10, // Add elevation
          borderRadius: BorderRadius.circular(10), // Optional: Rounded corners
          shadowColor: Colors.grey,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: colors[Index % colors.length],
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      Spacer(),
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (context) {
                              return const PatientOrderList();
                            }),
                          );
                        },
                        child: Container(
                          width: 70,
                          height: 30,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            color: const Color.fromRGBO(129, 121, 88, 92),
                          ),
                          child: const Center(
                            child: Text(
                              "View All",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        height: 100,
                        width: 100,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10)),
                        child: Image.network(
                          filteredPatientList[Index].patientURl,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Name:${filteredPatientList[Index].PatientName}",
                                style: const TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.w600),
                              ),
                              Text(
                                "Age:${filteredPatientList[Index].PatientAge}",
                                style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: Color.fromRGBO(84, 84, 84, 1)),
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0, bottom: 8.0),
                    child: Row(
                      children: [
                        Text(
                          "Id:${filteredPatientList[Index].Pid}",
                          style: const TextStyle(
                              fontWeight: FontWeight.w500, fontSize: 12),
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () {
                            AssignPatinetId.SelectedId =
                                filteredPatientList[Index].Pid;
                            Navigator.of(context)
                                .push(MaterialPageRoute(builder: (context) {
                              return const Productcategory();
                            }));
                          },
                          child: Container(
                            width: 120,
                            height: 40,
                            decoration: BoxDecoration(
                              color: const Color.fromRGBO(26, 43, 105, 1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Center(
                              child: Text(
                                "Assign Medicine",
                                style: TextStyle(
                                    color: Colors.white, fontSize: 13),
                              ),
                            ),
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
      ),
    );
  }


    Future<File?> pickImageFromGallery() async {
    final ImagePicker picker = ImagePicker();

    // Pick an image
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      return File(pickedFile.path); // Return the selected image file
    } else {
      return null; // Return null if no image was picked
    }
  }

  List<Color> colors = <Color>[
    Color.fromRGBO(250, 232, 232, 1),
    const Color.fromRGBO(232, 237, 250, 1),
    const Color.fromRGBO(250, 249, 232, 1),
    const Color.fromRGBO(250, 232, 250, 1),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Patients List"),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4.0),
          child: Container(
            color: const Color.fromARGB(255, 143, 148, 150),
            height: 2.0,
          ),
        ),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(
                hintText: "Search for Patients",
                hintStyle: TextStyle(
                    color: Color.fromARGB(255, 80, 129, 175),
                    fontWeight: FontWeight.w200),
                filled: true,
                fillColor: Color.fromARGB(255, 229, 238, 245),
                border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.all(
                    Radius.circular(10),
                  ),
                ),
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: updateSearchQuery, // Call search function on input
            ),
            const SizedBox(height: 10),
            ListView.builder(
                physics: const ScrollPhysics(),
                shrinkWrap: true,
                scrollDirection: Axis.vertical,
                itemCount: filteredPatientList.length,
                itemBuilder: (BuildContext context, int Index) {
                  return patientList(Index);
                }),
          ],
        ),
      ),
    );
  }
}
