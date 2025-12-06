import 'package:flutter/material.dart';

void main(){
  runApp(
      MaterialApp(
          home: App()
      )
  );
}

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {

  double fontSizeValue = 20;
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text("sample"),
        centerTitle: true,
      ),
      body: Center(child: Text(
          "Welcome",
              style: TextStyle(fontSize: fontSizeValue),
      ),
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: () {
            setState(() {
              fontSizeValue++;
            });

            print(fontSizeValue);
          },
        child: Icon(Icons.add),
      ),
    );
  }
}
