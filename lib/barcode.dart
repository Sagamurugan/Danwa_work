import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_barcodes/barcodes.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const BarcodeApp());
}

class BarcodeApp extends StatelessWidget {
  const BarcodeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Flutter Barcode Demo",
      theme: ThemeData(
        textTheme: GoogleFonts.poppinsTextTheme(),
        primarySwatch: Colors.blue,
      ),
      home: const BarcodeHomePage(),
    );
  }
}

class BarcodeHomePage extends StatefulWidget {
  const BarcodeHomePage({super.key});

  @override
  State<BarcodeHomePage> createState() => _BarcodeHomePageState();
}

class _BarcodeHomePageState extends State<BarcodeHomePage> {
  final TextEditingController _controller =
  TextEditingController(text: "1234567890");


  final List<String> barcodeTypes = [
    "Code128",
    "Code39",
    "Code93",
    "EAN13",
    "EAN8",
    "UPC-A",
    "UPC-E",
    "Codabar",
    "QR Code",
    "DataMatrix",
  ];

  String selectedType = "Code128";

  @override
  void initState() {
    super.initState();


    _controller.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _controller.dispose(); 
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Flutter Barcode Generator"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [

            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Enter value",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),


            DropdownButton<String>(
              value: selectedType,
              isExpanded: true,
              items: barcodeTypes.map((type) {
                return DropdownMenuItem(
                  value: type,
                  child: Text(type),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedType = value!;
                });
              },
            ),

            const SizedBox(height: 30),


            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  child: SfBarcodeGenerator(
                    value: _controller.text,
                    showValue: true,
                    symbology: _getSymbology(selectedType),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }


  Symbology _getSymbology(String type) {
    switch (type) {
      case "Code39":
        return Code39();
      case "Code93":
        return Code93();
      case "EAN13":
        return EAN13();
      case "EAN8":
        return EAN8();
      case "UPC-A":
        return UPCA();
      case "UPC-E":
        return UPCE();
      case "Codabar":
        return Codabar();
      case "QR Code":
        return QRCode();
      case "DataMatrix":
        return DataMatrix();
      default:
        return Code128();
    }
  }
}
