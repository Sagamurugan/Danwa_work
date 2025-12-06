import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(ApiExample());
}

class ApiExample extends StatefulWidget {
  @override
  _ApiExampleState createState() => _ApiExampleState();
}

class _ApiExampleState extends State<ApiExample> {
  List users = [];

  @override
  void initState() {
    super.initState();
    fetchUsers();
  }

  Future<void> fetchUsers() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/users'),
    );
    setState(() {
      users = jsonDecode(response.body);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Real-Time JSON Example')),
        body: users.isEmpty
            ? Center(child: CircularProgressIndicator())
            : ListView(
          children: users.map((user) {
            return ListTile(
              leading: CircleAvatar(child: Text(user['id'].toString())),
              title: Text(user['name']),
              subtitle: Text(user['email']),
            );
          }).toList(),
        ),
      ),
    );
  }
}
