


import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:trackrx/hospital/add_cart.dart';
//import 'package:trackrx/hospital/antiboticsmodel.dart';
import 'package:trackrx/hospital/model_class/all_medicine_model.dart';
import 'package:trackrx/hospital/model_class/medicineassignlist.dart';
import 'package:trackrx/hospital/mybotttom_sheet.dart';

class Antibiotics extends StatefulWidget{

  const Antibiotics({super.key});
  @override

  State createState()=>_AntibioticsState();
}

class _AntibioticsState extends State{

  int addMedicineCountAnitibiotic=Medicineassignlist.selectedObject.length;

  List <AllMedicineModel> anitiboticList=[];
  bool like=true;


  void initState(){

    super.initState();
    getMethod();
    setState(() {
      
    });
  }

//////get method/////
   Future <void> getMethod()async{


    QuerySnapshot response=await FirebaseFirestore.instance.collection("AntiboticsMedicine").get();
    log("response:$response");

    for(int i=0;i<response.docs.length;i++){

    anitiboticList.add(
      AllMedicineModel(MedicineUrl: response.docs[i]['medicineUrl'], 
      MedicineName: response.docs[i]['medicineName'], 
      Tablet:response.docs[i]['tablet'], 
      Brand: response.docs[i]['medicineBrand'],
       Rupes:response.docs[i]['Rs'], 
       Offer: response.docs[i]['offer'], 
       Expiry: response.docs[i]['expiry'],
       id: response.docs[i].id,
       islike: true

       ),
    );
    }

    setState(() {
      
    });
    
  }

  

///////////anitibotic cart////////////////////
    Padding AntiboticsCart(int index) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Stack(
        children: [
          Container(
            width: 180,
            height: 370,
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(
                border: Border.all(width: 1),
                borderRadius: BorderRadius.circular(10)),
            child: Column(
               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
               crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(
                  height: 5,
                ),
                Row(
                  children: [
                    const Spacer(),
                    GestureDetector(
                      onTap: () {
                        if (like) {
                          like = false;
                          setState(() {});
                        } else {
                          like = true;
                          setState(() {});
                        }
                      },
                      child: (like)
                          ? const Icon(
                              Icons.favorite_outline,
                            )
                          : const Icon(
                              Icons.favorite,
                              color: Colors.red,
                            ),
                    ),
                    const SizedBox(
                      width: 10,
                    )
                  ],
                ),
                Container(
                  width: 100,
                // height: 120,
                  child: Image.network(
                    anitiboticList[index].MedicineUrl,
                    fit: BoxFit.cover,
                  ),
                ),
                Center(
                  child: Text(
                   anitiboticList[index].MedicineName ,
                    style:const  TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                   textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                Text(
                  anitiboticList[index].Tablet,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                 Center(
                   child: Text(
                    anitiboticList[index].Brand,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign:TextAlign.center,
                                   ),
                 ),
                const SizedBox(
                  height: 5,
                ),
                 Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                  Text(
                     "RS:${anitiboticList[index].Rupes}",
                      style:const  TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
                    ),
                  const   SizedBox(
                      width: 10,
                    ),
                     Text(
                      anitiboticList[index].Offer,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: Colors.brown,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 5,
                ),
                 Text(
                  "Expiry:${anitiboticList[index].Expiry}",
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign:TextAlign.center,
                ),
              //  Spacer(),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: GestureDetector(
                    onTap: () {
                      MyBottomSheet.showAddCardBottomSheet(context,anitiboticList[index],"AntiboticsMedicine");
                    },
                    child: Container(
                      width: 200,
                      height: 35,
                      decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(10)),
                      child: const Center(
                        child: const Text(
                          "ADD TO CART",
                          style: TextStyle(
                            fontSize: 15,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
          Positioned(
            top: 5,
            left: 5,
            child: Container(
              padding: EdgeInsets.all(2),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: Colors.red,
              ),
              child: const Text(
                "In Stock",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }



  @override
 
  Widget build(BuildContext context){

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Anitibiotics",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.blue,
        actions:  [
          Icon(Icons.search,
          color: Colors.white,
          ),
          SizedBox(
            width: 20,
          ),
          GestureDetector(
              onTap: () {
                 
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) {
                      return  const AddCart();
                    },
                  ),
                );
                 addMedicineCountAnitibiotic=0;
                 setState(() {
                   
                 });
              },
              child: Column(
                children: [
                  (addMedicineCountAnitibiotic==0)?
                  Container(
                    width: 30,
                    height: 20,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      //color: Colors.red,
                    ),
                    child: const  Center(
                      child:  Text("",
                      
                        style:const  TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: Colors.red,
                        ),
                      ),
                    ),
                  ): Container(
                    width: 30,
                    height: 20,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.red,
                    ),
                    child:   Center(
                      child:  Text("$addMedicineCountAnitibiotic",
                      
                        style:const  TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.shopping_cart,
                    color: Colors.red,
                  ),
                ],
              )),
        ],
      ),

       body: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 3 columns
            childAspectRatio: 1 / 1.9, // Adjust aspect ratio as needed

            // crossAxisSpacing: 8.0, // Space between columns
            mainAxisSpacing: 0, // Space between rows
          ),
          itemCount: anitiboticList.length,
          itemBuilder: (BuildContext context, int index) {
           
            return AntiboticsCart(index);
          }
          
          ),



      // body: Padding(
      //   padding: const EdgeInsets.all(10),
      //   child: SingleChildScrollView(
      //     scrollDirection: Axis.vertical,
      //     child: Column(
      //       crossAxisAlignment: CrossAxisAlignment.start,
      //       children: [
      //         Row(
      //           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      //           children: [
      //             Container(
      //               width: 180,
      //               height: 370,
      //               decoration: BoxDecoration(
      //                   border: Border.all(width: 1),
      //                   borderRadius: BorderRadius.circular(10)),
      //               child: Expanded(
      //                 child: Column(
      //                   children: [
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Row(
      //                       children: [
      //                         Spacer(),
      //                         Icon(Icons.favorite_outline),
      //                         SizedBox(
      //                           width: 10,
      //                         )
      //                       ],
      //                     ),
      //                     Container(
      //                       width: 100,
      //                       height: 120,
      //                       child: Image.network(
      //                         "https://tse3.mm.bing.net/th?id=OIP.cmOxIIHCN0J1b8CUnMtcQgHaGA&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "PODOXIM 100MG DRY DYRUP",
      //                       style: TextStyle(
      //                         fontSize: 15,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                       textAlign: TextAlign.center,
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Bottle of 30 ml",
      //                       style: TextStyle(
      //                         fontSize: 10,
      //                         fontWeight: FontWeight.w700,
      //                         color: Colors.grey,
      //                       ),
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Cefpodxime Proxetil 100mg/5ml",
      //                       style: TextStyle(
      //                         fontSize: 12,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                       textAlign: TextAlign.center,
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Row(
      //                       mainAxisAlignment: MainAxisAlignment.center,
      //                       children: [
      //                         const Text(
      //                           " RS:79",
      //                           style: TextStyle(
      //                               fontSize: 10, fontWeight: FontWeight.w500),
      //                         ),
      //                         SizedBox(
      //                           width: 10,
      //                         ),
      //                         const Text(
      //                           "34% OFF",
      //                           style: TextStyle(
      //                             fontSize: 10,
      //                             fontWeight: FontWeight.w700,
      //                             color: Colors.brown,
      //                           ),
      //                         ),
      //                       ],
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Expiry:05/2025",
      //                       style: TextStyle(
      //                         fontSize: 12,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                     ),
      //                     Spacer(),
      //                     Padding(
      //                       padding: const EdgeInsets.all(10),
      //                       child: Container(
      //                         width: 200,
      //                         height: 35,
      //                         decoration: BoxDecoration(
      //                             color: Colors.blue,
      //                             borderRadius: BorderRadius.circular(10)),
      //                         child: const Center(
      //                           child: const Text(
      //                             "ADD TO CART",
      //                             style: TextStyle(
      //                               fontSize: 15,
      //                             ),
      //                             textAlign: TextAlign.center,
      //                           ),
      //                         ),
      //                       ),
      //                     )
      //                   ],
      //                 ),
      //               ),
      //             ),
          
      //             ////////////////second card//////////////////
      //             Container(
      //               width: 180,
      //               height: 370,
      //               decoration: BoxDecoration(
      //                   border: Border.all(width: 1),
      //                   borderRadius: BorderRadius.circular(10)),
      //               child: Expanded(
      //                 child: Column(
      //                   children: [
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Row(
      //                       children: [
      //                         Spacer(),
      //                         Icon(Icons.favorite_outline),
      //                         SizedBox(
      //                           width: 10,
      //                         )
      //                       ],
      //                     ),
      //                     Container(
      //                       width: 100,
      //                       height: 120,
      //                       child: Image.network(
      //                         "https://tse3.mm.bing.net/th?id=OIP.x1R8_2JWOwiACkfc9vHaUgHaHa&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "PODOXIM 50MG DRY DYRUP",
      //                       style: TextStyle(
      //                         fontSize: 15,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                       textAlign: TextAlign.center,
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Bottle of 30ml",
      //                       style: TextStyle(
      //                         fontSize: 10,
      //                         fontWeight: FontWeight.w700,
      //                         color: Colors.grey,
      //                       ),
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Cefpodoxmine Proxetil 50mg/5ml",
      //                       style: TextStyle(
      //                         fontSize: 12,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                       textAlign: TextAlign.center,
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Row(
      //                       mainAxisAlignment: MainAxisAlignment.center,
      //                       children: [
      //                         const Text(
      //                           " RS:49",
      //                           style: TextStyle(
      //                               fontSize: 10, fontWeight: FontWeight.w500),
      //                         ),
      //                         SizedBox(
      //                           width: 10,
      //                         ),
      //                         const Text(
      //                           "44% OFF",
      //                           style: TextStyle(
      //                             fontSize: 10,
      //                             fontWeight: FontWeight.w700,
      //                             color: Colors.brown,
      //                           ),
      //                         ),
      //                       ],
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Expiry:02/2025",
      //                       style: TextStyle(
      //                         fontSize: 12,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                     ),
      //                     Spacer(),
      //                     Padding(
      //                       padding: const EdgeInsets.all(10),
      //                       child: Container(
      //                         width: 200,
      //                         height: 35,
      //                         decoration: BoxDecoration(
      //                             color: Colors.blue,
      //                             borderRadius: BorderRadius.circular(10)),
      //                         child: const Center(
      //                           child: const Text(
      //                             "ADD TO CART",
      //                             style: TextStyle(
      //                               fontSize: 15,
      //                             ),
      //                             textAlign: TextAlign.center,
      //                           ),
      //                         ),
      //                       ),
      //                     )
      //                   ],
      //                 ),
      //               ),
      //             ),
      //           ],
      //         ),
          
      //         const SizedBox(
      //           height: 10,
      //         ),
          
      //         //////// second Row///////////////////
      //         Row(
      //           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      //           children: [
      //             Container(
      //               width: 180,
      //               height: 370,
      //               decoration: BoxDecoration(
      //                   border: Border.all(width: 1),
      //                   borderRadius: BorderRadius.circular(10)),
      //               child: Expanded(
      //                 child: Column(
      //                   children: [
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Row(
      //                       children: [
      //                         Spacer(),
      //                         Icon(Icons.favorite_outline),
      //                         SizedBox(
      //                           width: 10,
      //                         )
      //                       ],
      //                     ),
      //                     Container(
      //                       width: 100,
      //                       height: 120,
      //                       child: Image.network(
      //                         "https://tse2.mm.bing.net/th?id=OIP.K7sJPJElEhKs4dB64iTboAHaFj&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "CRITEX TABLET",
      //                       style: TextStyle(
      //                         fontSize: 15,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                       textAlign: TextAlign.center,
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Strip of 10 Tablets",
      //                       style: TextStyle(
      //                         fontSize: 10,
      //                         fontWeight: FontWeight.w700,
      //                         color: Colors.grey,
      //                       ),
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Cefixime 200mg+Sulbactam 150mg",
      //                       style: TextStyle(
      //                         fontSize: 12,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                        textAlign: TextAlign.center,
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Row(
      //                       mainAxisAlignment: MainAxisAlignment.center,
      //                       children: [
      //                         const Text(
      //                           " RS:132",
      //                           style: TextStyle(
      //                               fontSize: 10, fontWeight: FontWeight.w500),
      //                         ),
      //                         SizedBox(
      //                           width: 10,
      //                         ),
      //                         const Text(
      //                           "76% OFF",
      //                           style: TextStyle(
      //                             fontSize: 10,
      //                             fontWeight: FontWeight.w700,
      //                             color: Colors.brown,
      //                           ),
      //                         ),
      //                       ],
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Expiry:08/2025",
      //                       style: TextStyle(
      //                         fontSize: 12,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                     ),
      //                     Spacer(),
      //                     Padding(
      //                       padding: const EdgeInsets.all(10),
      //                       child: Container(
      //                         width: 200,
      //                         height: 35,
      //                         decoration: BoxDecoration(
      //                             color: Colors.blue,
      //                             borderRadius: BorderRadius.circular(10)),
      //                         child: const Center(
      //                           child: const Text(
      //                             "ADD TO CART",
      //                             style: TextStyle(
      //                               fontSize: 15,
      //                             ),
      //                             textAlign: TextAlign.center,
      //                           ),
      //                         ),
      //                       ),
      //                     )
      //                   ],
      //                 ),
      //               ),
      //             ),
          
      //             ////////////////second card//////////////////
      //             Container(
      //               width: 180,
      //               height: 370,
      //               decoration: BoxDecoration(
      //                   border: Border.all(width: 1),
      //                   borderRadius: BorderRadius.circular(10)),
      //               child: Expanded(
      //                 child: Column(
      //                   children: [
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Row(
      //                       children: [
      //                         Spacer(),
      //                         Icon(Icons.favorite_outline),
      //                         SizedBox(
      //                           width: 10,
      //                         )
      //                       ],
      //                     ),
      //                     Container(
      //                       width: 100,
      //                       height: 120,
      //                       child: Image.network(
      //                         "https://tse4.mm.bing.net/th?id=OIP.b-nwKqny0Ez1-6McM0lXWAHaGT&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "FLOCLOVIR 250MG TABLET",
      //                       style: TextStyle(
      //                         fontSize: 15,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                       textAlign: TextAlign.center,
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Strip of 6 Tablets",
      //                       style: TextStyle(
      //                         fontSize: 10,
      //                         fontWeight: FontWeight.w700,
      //                         color: Colors.grey,
      //                       ),
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Famciclovir 250mg ",
      //                       style: TextStyle(
      //                         fontSize: 12,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                       textAlign: TextAlign.center,
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Row(
      //                       mainAxisAlignment: MainAxisAlignment.center,
      //                       children: [
      //                         const Text(
      //                           " RS:160",
      //                           style: TextStyle(
      //                               fontSize: 10, fontWeight: FontWeight.w500),
      //                         ),
      //                         SizedBox(
      //                           width: 10,
      //                         ),
      //                         const Text(
      //                           "76% OFF",
      //                           style: TextStyle(
      //                             fontSize: 10,
      //                             fontWeight: FontWeight.w700,
      //                             color: Colors.brown,
      //                           ),
      //                         ),
      //                       ],
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Expiry:02/2025",
      //                       style: TextStyle(
      //                         fontSize: 12,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                     ),
      //                     Spacer(),
      //                     Padding(
      //                       padding: const EdgeInsets.all(10),
      //                       child: Container(
      //                         width: 200,
      //                         height: 35,
      //                         decoration: BoxDecoration(
      //                             color: Colors.blue,
      //                             borderRadius: BorderRadius.circular(10)),
      //                         child: const Center(
      //                           child: const Text(
      //                             "ADD TO CART",
      //                             style: TextStyle(
      //                               fontSize: 15,
      //                             ),
      //                             textAlign: TextAlign.center,
      //                           ),
      //                         ),
      //                       ),
      //                     )
      //                   ],
      //                 ),
      //               ),
      //             ),
      //           ],
      //         ),

      //         const SizedBox(
      //           height: 10,
      //         ),
          
          
      //         /////Third Row/////////////////////////
          
      //         Row(
      //           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      //           children: [
      //             Container(
      //               width: 180,
      //               height: 370,
      //               decoration: BoxDecoration(
      //                   border: Border.all(width: 1),
      //                   borderRadius: BorderRadius.circular(10)),
      //               child: Expanded(
      //                 child: Column(
      //                   children: [
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Row(
      //                       children: [
      //                         Spacer(),
      //                         Icon(Icons.favorite_outline),
      //                         SizedBox(
      //                           width: 10,
      //                         )
      //                       ],
      //                     ),
      //                     Container(
      //                       width: 100,
      //                       height: 120,
      //                       child: Image.network(
      //                         "https://tse3.mm.bing.net/th?id=OIP.b2gKIAgusTA8pXQAswjVUwHaHa&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "AZIPEN 100 DT TABLET",
      //                       style: TextStyle(
      //                         fontSize: 15,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                       textAlign: TextAlign.center,
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Strip of 3 Tablets",
      //                       style: TextStyle(
      //                         fontSize: 10,
      //                         fontWeight: FontWeight.w700,
      //                         color: Colors.grey,
      //                       ),
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Azithromycin 100mg Dispersible Tablet",
      //                       style: TextStyle(
      //                         fontSize: 12,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                        textAlign: TextAlign.center,
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Row(
      //                       mainAxisAlignment: MainAxisAlignment.center,
      //                       children: [
      //                         const Text(
      //                           " RS:135",
      //                           style: TextStyle(
      //                               fontSize: 10, fontWeight: FontWeight.w500),
      //                         ),
      //                         SizedBox(
      //                           width: 10,
      //                         ),
      //                         const Text(
      //                           "76% OFF",
      //                           style: TextStyle(
      //                             fontSize: 10,
      //                             fontWeight: FontWeight.w700,
      //                             color: Colors.brown,
      //                           ),
      //                         ),
      //                       ],
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Expiry:08/2026",
      //                       style: TextStyle(
      //                         fontSize: 12,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                     ),
      //                     Spacer(),
      //                     Padding(
      //                       padding: const EdgeInsets.all(10),
      //                       child: Container(
      //                         width: 200,
      //                         height: 35,
      //                         decoration: BoxDecoration(
      //                             color: Colors.blue,
      //                             borderRadius: BorderRadius.circular(10)),
      //                         child: const Center(
      //                           child: const Text(
      //                             "ADD TO CART",
      //                             style: TextStyle(
      //                               fontSize: 15,
      //                             ),
      //                             textAlign: TextAlign.center,
      //                           ),
      //                         ),
      //                       ),
      //                     )
      //                   ],
      //                 ),
      //               ),
      //             ),
          
      //             ////////////////second card//////////////////
      //             Container(
      //               width: 180,
      //               height: 370,
      //               decoration: BoxDecoration(
      //                   border: Border.all(width: 1),
      //                   borderRadius: BorderRadius.circular(10)),
      //               child: Expanded(
      //                 child: Column(
      //                   children: [
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Row(
      //                       children: [
      //                         Spacer(),
      //                         Icon(Icons.favorite_outline),
      //                         SizedBox(
      //                           width: 10,
      //                         )
      //                       ],
      //                     ),
      //                     Container(
      //                       width: 100,
      //                       height: 120,
      //                       child: Image.network(
      //                         "https://tse4.mm.bing.net/th?id=OIP.UDT-5E1eiTPBghlkUuOvlAHaHa&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "AMTHRO LB 250 TABLET",
      //                       style: TextStyle(
      //                         fontSize: 15,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                       textAlign: TextAlign.center,
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Strip of 10 Tablets",
      //                       style: TextStyle(
      //                         fontSize: 10,
      //                         fontWeight: FontWeight.w700,
      //                         color: Colors.grey,
      //                       ),
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Azithromycyin 250mg+ Lactic Acid ",
      //                       style: TextStyle(
      //                         fontSize: 12,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                       textAlign: TextAlign.center,
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Row(
      //                       mainAxisAlignment: MainAxisAlignment.center,
      //                       children: [
      //                         const Text(
      //                           " RS:450",
      //                           style: TextStyle(
      //                               fontSize: 10, fontWeight: FontWeight.w500),
      //                         ),
      //                         SizedBox(
      //                           width: 10,
      //                         ),
      //                         const Text(
      //                           "78% OFF",
      //                           style: TextStyle(
      //                             fontSize: 10,
      //                             fontWeight: FontWeight.w700,
      //                             color: Colors.brown,
      //                           ),
      //                         ),
      //                       ],
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Expiry:02/2025",
      //                       style: TextStyle(
      //                         fontSize: 12,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                     ),
      //                     Spacer(),
      //                     Padding(
      //                       padding: const EdgeInsets.all(10),
      //                       child: Container(
      //                         width: 200,
      //                         height: 35,
      //                         decoration: BoxDecoration(
      //                             color: Colors.blue,
      //                             borderRadius: BorderRadius.circular(10)),
      //                         child: const Center(
      //                           child: const Text(
      //                             "ADD TO CART",
      //                             style: TextStyle(
      //                               fontSize: 15,
      //                             ),
      //                             textAlign: TextAlign.center,
      //                           ),
      //                         ),
      //                       ),
      //                     )
      //                   ],
      //                 ),
      //               ),
      //             ),
      //           ],
      //         ),
      //     const SizedBox(
      //           height: 10,
      //         ),
          
      //         /////// fourth ROw///////////////////////////
          
      //         Row(
      //           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      //           children: [
      //             Container(
      //               width: 180,
      //               height: 370,
      //               decoration: BoxDecoration(
      //                   border: Border.all(width: 1),
      //                   borderRadius: BorderRadius.circular(10)),
      //               child: Expanded(
      //                 child: Column(
      //                   children: [
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Row(
      //                       children: [
      //                         Spacer(),
      //                         Icon(Icons.favorite_outline),
      //                         SizedBox(
      //                           width: 10,
      //                         )
      //                       ],
      //                     ),
      //                     Container(
      //                       width: 100,
      //                       height: 120,
      //                       child: Image.network(
      //                         "https://tse1.mm.bing.net/th?id=OIP.ieukwe7MvKYDm-D4Xvl67QHaG6&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "AMTHRO LB 500 TABLET",
      //                       style: TextStyle(
      //                         fontSize: 15,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                       textAlign: TextAlign.center,
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Strip of 5 Tablets",
      //                       style: TextStyle(
      //                         fontSize: 10,
      //                         fontWeight: FontWeight.w700,
      //                         color: Colors.grey,
      //                       ),
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Azithromycin 500mg+ Lactic Acid",
      //                       style: TextStyle(
      //                         fontSize: 12,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                        textAlign: TextAlign.center,
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Row(
      //                       mainAxisAlignment: MainAxisAlignment.center,
      //                       children: [
      //                         const Text(
      //                           " RS:90",
      //                           style: TextStyle(
      //                               fontSize: 10, fontWeight: FontWeight.w500),
      //                         ),
      //                         SizedBox(
      //                           width: 10,
      //                         ),
      //                         const Text(
      //                           "76% OFF",
      //                           style: TextStyle(
      //                             fontSize: 10,
      //                             fontWeight: FontWeight.w700,
      //                             color: Colors.brown,
      //                           ),
      //                         ),
      //                       ],
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Expiry:10/2026",
      //                       style: TextStyle(
      //                         fontSize: 12,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                     ),
      //                     Spacer(),
      //                     Padding(
      //                       padding: const EdgeInsets.all(10),
      //                       child: Container(
      //                         width: 200,
      //                         height: 35,
      //                         decoration: BoxDecoration(
      //                             color: Colors.blue,
      //                             borderRadius: BorderRadius.circular(10)),
      //                         child: const Center(
      //                           child: const Text(
      //                             "ADD TO CART",
      //                             style: TextStyle(
      //                               fontSize: 15,
      //                             ),
      //                             textAlign: TextAlign.center,
      //                           ),
      //                         ),
      //                       ),
      //                     )
      //                   ],
      //                 ),
      //               ),
      //             ),

                
          
      //             ////////////////second card//////////////////
      //             Container(
      //               width: 180,
      //               height: 370,
      //               decoration: BoxDecoration(
      //                   border: Border.all(width: 1),
      //                   borderRadius: BorderRadius.circular(10)),
      //               child: Expanded(
      //                 child: Column(
      //                   children: [
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Row(
      //                       children: [
      //                         Spacer(),
      //                         Icon(Icons.favorite_outline),
      //                         SizedBox(
      //                           width: 10,
      //                         )
      //                       ],
      //                     ),
      //                     Container(
      //                       width: 100,
      //                       height: 120,
      //                       child: Image.network(
      //                         "https://tse3.mm.bing.net/th?id=OIP.JP8efZ_hNeUA8Thd07sv2wHaHa&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "CEFIBET LB 200 TABLET",
      //                       style: TextStyle(
      //                         fontSize: 15,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                       textAlign: TextAlign.center,
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Strip of 10 Tablets",
      //                       style: TextStyle(
      //                         fontSize: 10,
      //                         fontWeight: FontWeight.w700,
      //                         color: Colors.grey,
      //                       ),
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Cefixime(200mg) + Lactic Acid ",
      //                       style: TextStyle(
      //                         fontSize: 12,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                       textAlign: TextAlign.center,
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Row(
      //                       mainAxisAlignment: MainAxisAlignment.center,
      //                       children: [
      //                         const Text(
      //                           " RS:6",
      //                           style: TextStyle(
      //                               fontSize: 10, fontWeight: FontWeight.w500),
      //                         ),
      //                         SizedBox(
      //                           width: 10,
      //                         ),
      //                         const Text(
      //                           "78% OFF",
      //                           style: TextStyle(
      //                             fontSize: 10,
      //                             fontWeight: FontWeight.w700,
      //                             color: Colors.brown,
      //                           ),
      //                         ),
      //                       ],
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Expiry:02/2025",
      //                       style: TextStyle(
      //                         fontSize: 12,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                     ),
      //                     Spacer(),
      //                     Padding(
      //                       padding: const EdgeInsets.all(10),
      //                       child: Container(
      //                         width: 200,
      //                         height: 35,
      //                         decoration: BoxDecoration(
      //                             color: Colors.blue,
      //                             borderRadius: BorderRadius.circular(10)),
      //                         child: const Center(
      //                           child: const Text(
      //                             "ADD TO CART",
      //                             style: TextStyle(
      //                               fontSize: 15,
      //                             ),
      //                             textAlign: TextAlign.center,
      //                           ),
      //                         ),
      //                       ),
      //                     )
      //                   ],
      //                 ),
      //               ),
      //             ),
      //           ],
      //         ),

      //         const SizedBox(
      //           height: 10,
      //         ),
          
          
      //         //////////sixth Row////
          
      //         Row(
      //           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      //           children: [
      //             Container(
      //               width: 180,
      //               height: 370,
      //               decoration: BoxDecoration(
      //                   border: Border.all(width: 1),
      //                   borderRadius: BorderRadius.circular(10)),
      //               child: Expanded(
      //                 child: Column(
      //                   children: [
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Row(
      //                       children: [
      //                         Spacer(),
      //                         Icon(Icons.favorite_outline),
      //                         SizedBox(
      //                           width: 10,
      //                         )
      //                       ],
      //                     ),
      //                     Container(
      //                       width: 100,
      //                       height: 120,
      //                       child: Image.network(
      //                         "https://tse4.mm.bing.net/th?id=OIP.nXVH5rkA3tGson0rcMBDBgHaE7&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "PODOXIM OF TABLET",
      //                       style: TextStyle(
      //                         fontSize: 15,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                       textAlign: TextAlign.center,
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Strip of 15 Tablets",
      //                       style: TextStyle(
      //                         fontSize: 10,
      //                         fontWeight: FontWeight.w700,
      //                         color: Colors.grey,
      //                       ),
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Cefpodoxime 200mg+ ofloxacin 200mg",
      //                       style: TextStyle(
      //                         fontSize: 12,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                        textAlign: TextAlign.center,
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Row(
      //                       mainAxisAlignment: MainAxisAlignment.center,
      //                       children: [
      //                         const Text(
      //                           " RS:33",
      //                           style: TextStyle(
      //                               fontSize: 10, fontWeight: FontWeight.w500),
      //                         ),
      //                         SizedBox(
      //                           width: 10,
      //                         ),
      //                         const Text(
      //                           "76% OFF",
      //                           style: TextStyle(
      //                             fontSize: 10,
      //                             fontWeight: FontWeight.w700,
      //                             color: Colors.brown,
      //                           ),
      //                         ),
      //                       ],
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Expiry:10/2026",
      //                       style: TextStyle(
      //                         fontSize: 12,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                     ),
      //                     Spacer(),
      //                     Padding(
      //                       padding: const EdgeInsets.all(10),
      //                       child: Container(
      //                         width: 200,
      //                         height: 35,
      //                         decoration: BoxDecoration(
      //                             color: Colors.blue,
      //                             borderRadius: BorderRadius.circular(10)),
      //                         child: const Center(
      //                           child: const Text(
      //                             "ADD TO CART",
      //                             style: TextStyle(
      //                               fontSize: 15,
      //                             ),
      //                             textAlign: TextAlign.center,
      //                           ),
      //                         ),
      //                       ),
      //                     )
      //                   ],
      //                 ),
      //               ),
      //             ),
          
      //             ////////////////second card//////////////////
      //             Container(
      //               width: 180,
      //               height: 370,
      //               decoration: BoxDecoration(
      //                   border: Border.all(width: 1),
      //                   borderRadius: BorderRadius.circular(10)),
      //               child: Expanded(
      //                 child: Column(
      //                   children: [
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Row(
      //                       children: [
      //                         Spacer(),
      //                         Icon(Icons.favorite_outline),
      //                         SizedBox(
      //                           width: 10,
      //                         )
      //                       ],
      //                     ),
      //                     Container(
      //                       width: 100,
      //                       height: 120,
      //                       child: Image.network(
      //                         "https://tse3.mm.bing.net/th?id=OIP.W1u0CWG3GHNEwV-En_-dCwHaE0&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "CARGOBID TZ / CIPROFLAV TABLET",
      //                       style: TextStyle(
      //                         fontSize: 15,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                       textAlign: TextAlign.center,
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Strip of 10 Tablets",
      //                       style: TextStyle(
      //                         fontSize: 10,
      //                         fontWeight: FontWeight.w700,
      //                         color: Colors.grey,
      //                       ),
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Ciprofloxacin 500mg+ Tinidazole 600mg ",
      //                       style: TextStyle(
      //                         fontSize: 12,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                       textAlign: TextAlign.center,
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Row(
      //                       mainAxisAlignment: MainAxisAlignment.center,
      //                       children: [
      //                         const Text(
      //                           " RS:50",
      //                           style: TextStyle(
      //                               fontSize: 10, fontWeight: FontWeight.w500),
      //                         ),
      //                         SizedBox(
      //                           width: 10,
      //                         ),
      //                         const Text(
      //                           "78% OFF",
      //                           style: TextStyle(
      //                             fontSize: 10,
      //                             fontWeight: FontWeight.w700,
      //                             color: Colors.brown,
      //                           ),
      //                         ),
      //                       ],
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Expiry:02/2025",
      //                       style: TextStyle(
      //                         fontSize: 12,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                     ),
      //                     Spacer(),
      //                     Padding(
      //                       padding: const EdgeInsets.all(10),
      //                       child: Container(
      //                         width: 200,
      //                         height: 35,
      //                         decoration: BoxDecoration(
      //                             color: Colors.blue,
      //                             borderRadius: BorderRadius.circular(10)),
      //                         child: const Center(
      //                           child: const Text(
      //                             "ADD TO CART",
      //                             style: TextStyle(
      //                               fontSize: 15,
      //                             ),
      //                             textAlign: TextAlign.center,
      //                           ),
      //                         ),
      //                       ),
      //                     )
      //                   ],
      //                 ),
      //               ),
      //             ),
      //           ],
      //         ),

      //         const SizedBox(
      //           height: 10,
      //         ),
          
          
      //         //////////seventh Row/////////////
              
      //          Row(
      //           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      //           children: [
      //             Container(
      //               width: 180,
      //               height: 370,
      //               decoration: BoxDecoration(
      //                   border: Border.all(width: 1),
      //                   borderRadius: BorderRadius.circular(10)),
      //               child: Expanded(
      //                 child: Column(
      //                   children: [
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Row(
      //                       children: [
      //                         Spacer(),
      //                         Icon(Icons.favorite_outline),
      //                         SizedBox(
      //                           width: 10,
      //                         )
      //                       ],
      //                     ),
      //                     Container(
      //                       width: 100,
      //                       height: 120,
      //                       child: Image.network(
      //                         "https://tse3.mm.bing.net/th?id=OIP.uPYmQzpS76ov8X0G1Je6YwHaH3&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "AFNOBACT CV TABLET",
      //                       style: TextStyle(
      //                         fontSize: 15,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                       textAlign: TextAlign.center,
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Strip of 15 Tablets",
      //                       style: TextStyle(
      //                         fontSize: 10,
      //                         fontWeight: FontWeight.w700,
      //                         color: Colors.grey,
      //                       ),
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Faropenem 200mg+ Clavulanic Acid 125mg",
      //                       style: TextStyle(
      //                         fontSize: 12,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                        textAlign: TextAlign.center,
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Row(
      //                       mainAxisAlignment: MainAxisAlignment.center,
      //                       children: [
      //                         const Text(
      //                           " RS:450",
      //                           style: TextStyle(
      //                               fontSize: 10, fontWeight: FontWeight.w500),
      //                         ),
      //                         SizedBox(
      //                           width: 10,
      //                         ),
      //                         const Text(
      //                           "51% OFF",
      //                           style: TextStyle(
      //                             fontSize: 10,
      //                             fontWeight: FontWeight.w700,
      //                             color: Colors.brown,
      //                           ),
      //                         ),
      //                       ],
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Expiry:10/2026",
      //                       style: TextStyle(
      //                         fontSize: 12,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                     ),
      //                     Spacer(),
      //                     Padding(
      //                       padding: const EdgeInsets.all(10),
      //                       child: Container(
      //                         width: 200,
      //                         height: 35,
      //                         decoration: BoxDecoration(
      //                             color: Colors.blue,
      //                             borderRadius: BorderRadius.circular(10)),
      //                         child: const Center(
      //                           child: const Text(
      //                             "ADD TO CART",
      //                             style: TextStyle(
      //                               fontSize: 15,
      //                             ),
      //                             textAlign: TextAlign.center,
      //                           ),
      //                         ),
      //                       ),
      //                     )
      //                   ],
      //                 ),
      //               ),
      //             ),
          
      //             ////////////////second card//////////////////
      //             Container(
      //               width: 180,
      //               height: 370,
      //               decoration: BoxDecoration(
      //                   border: Border.all(width: 1),
      //                   borderRadius: BorderRadius.circular(10)),
      //               child: Expanded(
      //                 child: Column(
      //                   children: [
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Row(
      //                       children: [
      //                         Spacer(),
      //                         Icon(Icons.favorite_outline),
      //                         SizedBox(
      //                           width: 10,
      //                         )
      //                       ],
      //                     ),
      //                     Container(
      //                       width: 100,
      //                       height: 120,
      //                       child: Image.network(
      //                         "https://tse3.mm.bing.net/th?id=OIP.VJznwmQXkWhIJQ4EsmUBVwHaEv&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "TRUXIME 50 DT TABLET",
      //                       style: TextStyle(
      //                         fontSize: 15,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                       textAlign: TextAlign.center,
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Strip of 10 Tablet",
      //                       style: TextStyle(
      //                         fontSize: 10,
      //                         fontWeight: FontWeight.w700,
      //                         color: Colors.grey,
      //                       ),
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Cefixime 50mg ",
      //                       style: TextStyle(
      //                         fontSize: 12,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                       textAlign: TextAlign.center,
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Row(
      //                       mainAxisAlignment: MainAxisAlignment.center,
      //                       children: [
      //                         const Text(
      //                           " RS:100",
      //                           style: TextStyle(
      //                               fontSize: 10, fontWeight: FontWeight.w500),
      //                         ),
      //                         SizedBox(
      //                           width: 10,
      //                         ),
      //                         const Text(
      //                           "78% OFF",
      //                           style: TextStyle(
      //                             fontSize: 10,
      //                             fontWeight: FontWeight.w700,
      //                             color: Colors.brown,
      //                           ),
      //                         ),
      //                       ],
      //                     ),
      //                     const SizedBox(
      //                       height: 5,
      //                     ),
      //                     const Text(
      //                       "Expiry:02/2025",
      //                       style: TextStyle(
      //                         fontSize: 12,
      //                         fontWeight: FontWeight.w700,
      //                       ),
      //                     ),
      //                     Spacer(),
      //                     Padding(
      //                       padding: const EdgeInsets.all(10),
      //                       child: Container(
      //                         width: 200,
      //                         height: 35,
      //                         decoration: BoxDecoration(
      //                             color: Colors.blue,
      //                             borderRadius: BorderRadius.circular(10)),
      //                         child: const Center(
      //                           child: const Text(
      //                             "ADD TO CART",
      //                             style: TextStyle(
      //                               fontSize: 15,
      //                             ),
      //                             textAlign: TextAlign.center,
      //                           ),
      //                         ),
      //                       ),
      //                     )
      //                   ],
      //                 ),
      //               ),
      //             ),
      //           ],
      //         ),
      //       ],
      //     ),
      //   ),
      // ),
   
    );
  }



}