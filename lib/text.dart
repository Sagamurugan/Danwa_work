import "package:flutter/material.dart";

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      title: "Text Widget",
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("Text widget"),
          centerTitle: true,
        ),
        body: Center(
          child: Text(
            "Hello,This is sample text widget",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 30,
              color:Colors.lightBlueAccent,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
              height: 2,
              fontStyle: FontStyle.italic,
            ),
          ),
        ),
      ),

    );
  }
}