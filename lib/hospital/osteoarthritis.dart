

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:trackrx/hospital/add_cart.dart';
import 'package:trackrx/hospital/model_class/all_medicine_model.dart';
import 'package:trackrx/hospital/model_class/medicineassignlist.dart';

import 'package:trackrx/hospital/mybotttom_sheet.dart';

class Osteoarthritis extends StatefulWidget{

  const Osteoarthritis({super.key});
  @override
  State createState()=>_OsteoarthritisState();

}
class _OsteoarthritisState extends State{

  bool like=true;
  int addMedicineCountOste=Medicineassignlist.selectedObject.length;

   List <AllMedicineModel> OsteoarthritisList=[];


   void initState(){

    super.initState();
    getMethod();
    setState(() {
      
    });
  }


   Padding OsteoarthritisCart(int index) {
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
                    OsteoarthritisList[index].MedicineUrl,
                    fit: BoxFit.cover,
                  ),
                ),
                Center(
                  child: Text(
                   OsteoarthritisList[index].MedicineName ,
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
                OsteoarthritisList[index].Tablet,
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
                  OsteoarthritisList[index].Brand,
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
                     "RS:${OsteoarthritisList[index].Rupes}",
                      style:const  TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
                    ),
                  const   SizedBox(
                      width: 10,
                    ),
                     Text(
                      OsteoarthritisList[index].Offer,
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
                  "Expiry:${OsteoarthritisList[index].Expiry}",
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
                      MyBottomSheet.showAddCardBottomSheet(context,OsteoarthritisList[index],"Osteoarthritis");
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


  //////////////////////////////////////////////////////
          Future <void> getMethod()async{


    QuerySnapshot response=await FirebaseFirestore.instance.collection("Osteoarthritis").get();
    //log("response:$response");

    for(int i=0;i<response.docs.length;i++){

    OsteoarthritisList.add(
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



  @override
   Widget build(BuildContext context){

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Osteoarthritis",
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
                      return const AddCart();
                    },
                  ),
                );
                 addMedicineCountOste=0;
                 setState(() {
                   
                 });
              },
              child: Column(
                children: [
                  (addMedicineCountOste==0)?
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
                      child:  Text("$addMedicineCountOste",
                      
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
          itemCount: OsteoarthritisList.length,
          itemBuilder: (BuildContext context, int index) {
           
            return OsteoarthritisCart(index);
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
      //                         "https://tse4.mm.bing.net/th?id=OIP.hWwW34lGcGNr2JuFheGs0gHaFj&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "MEGMAPURE 70/5600LU TABLET",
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
      //                       "Strip of 4 Packet",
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
      //                       "Sodium Alendronate 70mg",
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
      //                         "https://tse1.mm.bing.net/th?id=OIP.ht-hA2sQILy8EtrfjOvktQHaHa&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "CRAMPFREE TABLET",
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
      //                       "Strip of 10 Packet",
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
      //                       "Magnesium Bisglycinate 360mg + Vitamin B6 2mg",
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
      //                         "https://tse1.mm.bing.net/th?id=OIP.arJt254xWRevv_o8HjI2bwHaHa&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "FOSRISE 35MG TABLET",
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
      //                       "Risedronate 35mg",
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
      //                           "48% OFF",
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
      //                         "https://tse3.mm.bing.net/th?id=OIP.TpmlEcs1NY_Dq6RJCb7fUQHaHa&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "MYVESPIN 500 TABLET",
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
      //                       "Scutellaria Biacalensis,curcuma ",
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
      //                         "https://tse3.mm.bing.net/th?id=OIP.7P0GCFgg6japbhsrzUZvuwHaEv&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "MEG QCS 300MG TABLET",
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
      //                       "Hydroxychloroqunie 300mg",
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
      //                         "https://tse4.mm.bing.net/th?id=OIP.Iu0tyz72sdjMtQybdzgcygHaFj&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "DAXARO FORTE TABLET",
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
      //                       "Rosehip extract + Boswellia Serata + Chondroitin Sulfat ",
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
      //                         "https://tse4.mm.bing.net/th?id=OIP.iRA_fMvKp68CEV1ZMsZK8wHaEK&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "APROIN 25MG TABLET",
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
      //                       "Azathioprine 25mg",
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
      //                         "https://tse3.mm.bing.net/th?id=OIP.IUXJkQndufqt7LuaFLXDBQAAAA&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "RALOXIHEAL 60MG TABLET",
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
      //                       "Raloxifene 60mg ",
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
      //                         "https://tse1.mm.bing.net/th?id=OIP.rcAzcKupOW13V1QTaO9n-QHaHa&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "MULGICARE FORTE TABLET",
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
      //                       "Glucosamine 500mg +Chondroitin 50mg",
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
      //                         "https://tse1.mm.bing.net/th?id=OIP.w1MFkHqouSghMgfiwsOqIgHaHa&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "CHONDROFLEX GLOD TABLET",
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
      //                       "Glucosamine +Collagen Peptide + Chondroitin ",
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
      //                         "https://tse1.mm.bing.net/th?id=OIP.8_hwm119OP1rkKWbL5ElzQHaHa&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "ROSIWISH TRIO SOFTGEL TABLET",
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
      //                       "Rosehip Extract +Boswellia Serrata +Devils Claw Etract",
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
      //                       "NUMIJOINT",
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