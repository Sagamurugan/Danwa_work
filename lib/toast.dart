import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ToastExample(),
    );
  }
}

class ToastExample extends StatelessWidget {
  void showSimpleToast() {
    Fluttertoast.showToast(
      msg: "Hello, this is a Toast!",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.black54,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Flutter Toast Example')),
      body: Center(
        child: ElevatedButton(
          onPressed: showSimpleToast,
          child: Text('Show Toast'),
        ),
      ),
    );
  }
}
