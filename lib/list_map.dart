/*import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final List<String> fruits = ['Apple', 'Banana', 'Mango', 'Orange'];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('List.map() Example')),
        body: Column(
          children: fruits.map((fruit) {
            return Padding(
              padding: const EdgeInsets.all(10),
              child: Text(
                fruit,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
            );
          }).toList(),
        ),
      ),
    );
  }
} */

/*import 'package:flutter/material.dart';

void main() {
  runApp(ProductApp());
}

class ProductApp extends StatelessWidget {
  final List<Map<String, dynamic>> products = [
    {'name': 'Laptop', 'price': 55000},
    {'name': 'Phone', 'price': 25000},
    {'name': 'Tablet', 'price': 30000},
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('List of Map with json data')),
        body: Column(
          children: products.map((item) {
            return ListTile(
              leading: Icon(Icons.shopping_bag),
              title: Text(item['name']),
              subtitle: Text('Price: ₹${item['price']}'),
            );
          }).toList(),
        ),
      ),
    );
  }
}  */

import 'package:flutter/material.dart';

void main() {
  runApp(UserApp());
}

class UserApp extends StatelessWidget {
  // Simulating JSON data (like API response)
  final List<Map<String, dynamic>> users = [
    {
      "id": 1,
      "name": "Saga Murugan",
      "email": "saga@example.com",
      "city": "Chennai"
    },
    {
      "id": 2,
      "name": "Sabarinathan",
      "email": "sabari@example.com",
      "city": "Villupuram"
    },
    {
      "id": 3,
      "name": "Santhosh",
      "email": "sai@example.com",
      "city": "Chennai"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("JSON + List(map) Example")),
        body: ListView(
          children: users.map((user) {
            return Card(
              margin: const EdgeInsets.all(10),
              child: ListTile(
                leading: CircleAvatar(
                  child: Text(user['id'].toString()),
                ),
                title: Text(user['name']),
                subtitle: Text('${user['email']}\n${user['city']}'),
                isThreeLine: true,
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

