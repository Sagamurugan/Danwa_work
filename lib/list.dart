import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(
  home: Scaffold(
    appBar: AppBar(title: Text('ListView Example')),
    body: ListView(
      children: [
        for (var i = 1; i <= 10; i++)
          ListTile(
            leading: Icon(Icons.star),
            title: Text('Item $i'),
          ),
      ],
    ),
  ),
));
