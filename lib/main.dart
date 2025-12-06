import "package:flutter/material.dart";
import "row.dart";

void main(){
  runApp(
    MaterialApp(
      home: App()
    )
  );
}

class App extends StatelessWidget{
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.greenAccent,
        title: Text("Sample project"),
        centerTitle: true,
        actions: [
          TextButton(
            style: TextButton.styleFrom(
              backgroundColor: Colors.white,
            ),
            onPressed : () {},
            child: Text("Click This"),
          )
        ],
      ),

      body: Container(
        color:Colors.white24,
        height:1500,
        child:Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,


        children: [
          Container(
            height: 100,
            width: 100,
            color: Colors.red,
          ),
          Container(
            height: 100,
            width: 100,
            color: Colors.green,
          ),
          Container(
            height: 100,
            width: 100,
            color: Colors.grey,
          ),
          Container(
            height: 100,
            width: 100,
            color: Colors.lightBlueAccent,
          ),
          Container(
            height: 100,
            width: 100,
            color: Colors.purpleAccent,
          ),
        ],

      ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.greenAccent,
        foregroundColor: Colors.yellowAccent,
        onPressed: () {},
        child : Icon(Icons.adb_rounded),

      ),
    );
  }
}
