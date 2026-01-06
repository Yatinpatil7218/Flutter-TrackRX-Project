import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScanCodePage extends StatefulWidget {
  const ScanCodePage({super.key});
  @override
  State<ScanCodePage> createState() => _ScanCodePageState();
}

class _ScanCodePageState extends State<ScanCodePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Scan QR code"),
          actions: [
            IconButton(
                onPressed: () {
                  Navigator.pushNamed(context, "/generate");
                },
                icon: Icon(Icons.qr_code)),
          ],
        ),
        body: MobileScanner(
          controller: MobileScannerController(
              detectionSpeed: DetectionSpeed.noDuplicates),
          onDetect: (capture) {
            print("capture");
            final List<Barcode> barcodes = capture.barcodes;
            final Uint8List? image = capture.image;
            for (final barcode in barcodes) {
              Container(
                height: 200,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(color: Colors.deepOrange),
                child: Text(
                  'Barcode found!! ${barcode.rawValue}',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
              );
              print('Barcode found!! ${barcode.rawValue}');
            }

            if (image != null) {
              showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: Text(barcodes.first.rawValue ?? ""),
                      content: Image(image: MemoryImage(image)),
                    );
                  });
            }
          },
        ));
  }
}
