import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: LottieExample(),
  ));
}

class LottieExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Lottie Animation')),
      body: Center(
        child: Lottie.network(

          'https://assets2.lottiefiles.com/packages/lf20_touohxv0.json',
          width: 200,
          height: 200,
          repeat: true,
          animate: true,
        ),
      ),
    );
  }
}
