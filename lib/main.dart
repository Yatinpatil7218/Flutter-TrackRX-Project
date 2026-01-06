import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:trackrx/AuthenticationPatient/patient/registerpatient.dart';
import 'package:trackrx/Patient/patient.dart';
import 'package:trackrx/hospital/bargraph_ui.dart';
import 'package:trackrx/hospital/history_medicine.dart';
import 'package:trackrx/hospital/homepage.dart';
import 'package:trackrx/splashscreen.dart';
import 'AuthenticationPatient/splashscreen.dart';
import 'scannerpages/generateqr.dart';
import 'scannerpages/scanqrcode.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
      options: const FirebaseOptions(
          apiKey: "AIzaSyCjC09JvQcT61WlD3qx37xpTwrfwS2_-yc",
          appId: "1:782364550494: android:40ca73f7bc71efc9f21bcf",
          messagingSenderId: "782364550494",
          projectId: "trackrx-ea1da"));
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Firebase App',
      theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
          useMaterial3: true),
      routes: {
        "/generate": (context) => const GenerateQR(),
        "/scan": (context) => const ScanCodePage(),
      },
      //initialRoute: "/scan",
      //   home: ScanCodePage(),
      // );

      home://HistoryMedicine(),
      Homepage(),
          //Registerpatient(),
          //SplashScreen(),
    );
  }
}
