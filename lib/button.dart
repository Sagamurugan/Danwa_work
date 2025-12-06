import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: Text("Button Example")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () => print("Elevated Button Clicked"),
                child: Text("Elevated Button"),
              ),
              SizedBox(height: 15),
              OutlinedButton(
                onPressed: () => print("Outlined Button Clicked"),
                child: Text("Outlined Button"),
              ),
              SizedBox(height: 15),
              TextButton(
                onPressed: () => print("Text Button Clicked"),
                child: Text("Text Button"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
