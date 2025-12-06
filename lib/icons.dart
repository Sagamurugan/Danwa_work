import 'package:flutter/material.dart';

void main() => runApp(MyIconApp());

class MyIconApp extends StatelessWidget {
  const MyIconApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: Text("Icons Example"), centerTitle: true),
        body: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.home, color: Colors.blue, size: 40),
              SizedBox(width: 20),
              Icon(Icons.favorite, color: Colors.red, size: 40),
              SizedBox(width: 20),
              Icon(Icons.settings, color: Colors.grey, size: 40),
            ],
          ),
        ),
      ),
    );
  }
}
