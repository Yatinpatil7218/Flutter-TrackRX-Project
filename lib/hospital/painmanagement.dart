



import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:trackrx/hospital/add_cart.dart';
import 'package:trackrx/hospital/model_class/all_medicine_model.dart';
import 'package:trackrx/hospital/model_class/medicineassignlist.dart';
import 'package:trackrx/hospital/mybotttom_sheet.dart';

class PainManagement extends StatefulWidget{

  const PainManagement({super.key});
  @override
  State createState()=>_PainManagementState();
}

class _PainManagementState extends State{
int addMedicineCountPain=Medicineassignlist.selectedObject.length;
bool like=true;
 List <AllMedicineModel> PainManegementList=[];


   void initState(){

    super.initState();
    getMethod();
    setState(() {
      
    });
  }

  ///////
  ///
    Padding PainmanagemetCart(int index) {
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
                    PainManegementList[index].MedicineUrl,
                    fit: BoxFit.cover,
                  ),
                ),
                Center(
                  child: Text(
                   PainManegementList[index].MedicineName ,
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
                PainManegementList[index].Tablet,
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
                    PainManegementList[index].Brand,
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
                     "RS:${PainManegementList[index].Rupes}",
                      style:const  TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
                    ),
                  const   SizedBox(
                      width: 10,
                    ),
                     Text(
                      PainManegementList[index].Offer,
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
                  "Expiry:${PainManegementList[index].Expiry}",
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
                      MyBottomSheet.showAddCardBottomSheet(context,PainManegementList[index],"PainManagement");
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


///////////////////////////

//////get method/////
   Future <void> getMethod()async{


    QuerySnapshot response=await FirebaseFirestore.instance.collection("PainManagement").get();
    //log("response:$response");

    for(int i=0;i<response.docs.length;i++){

    PainManegementList.add(
      AllMedicineModel(MedicineUrl: response.docs[i]['medicineUrl'], 
      MedicineName: response.docs[i]['medicineName'], 
      Tablet:response.docs[i]['tablet'], 
      Brand: response.docs[i]['medicineBrand'],
       Rupes:response.docs[i]['Rs'], 
       Offer: response.docs[i]['offer'], 
       Expiry: response.docs[i]['expiry'],
       id: response.docs[i].id,
        islike: true,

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
          "Pain Management",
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
                 addMedicineCountPain=0;
                 setState(() {
                   
                 });
              },
              child: Column(
                children: [
                  (addMedicineCountPain==0)?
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
                      child:  Text("$addMedicineCountPain",
                      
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
          itemCount: PainManegementList.length,
          itemBuilder: (BuildContext context, int index) {
           
            return PainmanagemetCart(index);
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
      //                         "https://tse1.mm.bing.net/th?id=OIP.PLc40-tFXEGLhl7qXCyDmAHaHa&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "RELIEVEN 600MG TABLET",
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
      //                       "Lbuprfen 600mg",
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
      //                           " RS:16",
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
      //                         "https://tse2.mm.bing.net/th?id=OIP.Jq12qlBphc2SLkZY4UDsMQHaHa&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "DICLOSAID PLUS GEL",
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
      //                       "Tube Of 30gms",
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
      //                       "Diclofenac Diethylamine 3%+ Tramadol HCL 3%",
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
      //                           " RS:90",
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
      //                         "https://tse1.mm.bing.net/th?id=OIP.WsL7uEtJswfGh7c-_91xxAHaFL&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "DICLOSAID /DICLOZED 75MG",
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
      //                       "Ampoule of 1ml",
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
      //                       "Diclofenac 75mg",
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
      //                           " RS:72",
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
      //                         "https://tse2.mm.bing.net/th?id=OIP.Gu0nLg_AYYz4wSnIqIfYEAAAAA&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "LEEMOL ACTIVE TABLET",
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
      //                       "Paracetamol 650mg + Caffeine 50mg ",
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
      //                         "https://tse1.mm.bing.net/th?id=OIP.9D0nR4Zzpxndory-x3EB1QHaHa&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "MEGCOXIB S TABLET",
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
      //                       "Etoricoxib 60mg + Serratiopeptidase 10mg",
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
      //                           " RS:52",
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
      //                         "https://tse3.mm.bing.net/th?id=OIP.X47EMCLCqVFyaRuIJs8LjgHaHa&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "ZELDINAC PATCHES",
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
      //                       "Pack of 3 Patches",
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
      //                       "Diclofenac Diethylamine Transdermal Patch ",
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
      //                         "https://tse4.mm.bing.net/th?id=OIP.7mslEiHcaY6VBtl7z7KS0AAAAA&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "ALCINAC SP TABLET",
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
      //                       "Aceclofenac 100mg + Serrationpeptidase 15mg",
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
      //                           " RS:25",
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
      //                         "https://tse4.mm.bing.net/th?id=OIP.0lVwlSZENWoU93dkoc3xbwHaHa&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "TRYPSO BR FORTE TABLET",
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
      //                       "Trypsin 96mg + Bromelain 180mg ",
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
      //                           " RS:135",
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
      //                         "https://www.pharmahopers.com/assets/images/products/edded-55.png",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "KIVIDROT A / DEFIDROT A TABLET",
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
      //                       "Aceclofenac 100mg + Drotaverine 80mg",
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
      //                         "https://tse4.mm.bing.net/th?id=OIP.keyXaBrrTAqDKcVV15BuQwAAAA&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "ABETOROX 90MG TABLET",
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
      //                       "Etoricoxib 90mg ",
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
      //                         "https://tse4.mm.bing.net/th?id=OIP.NF_61qqwS_4xPryeXexiZQHaHb&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "PETROMEG TH TABLET",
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
      //                       "Lornoxicam 8mg+ Thiocolchicoside 4mg",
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
      //                         "https://tse1.mm.bing.net/th?id=OIP.cNdJim1ofifNKNI89ZZAUAHaHa&pid=Api&P=0&h=180",
      //                         fit: BoxFit.cover,
      //                       ),
      //                     ),
      //                     const Text(
      //                       "BACLOCOT 10MG TABLET",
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
      //                       "Baclofe 10mg",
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