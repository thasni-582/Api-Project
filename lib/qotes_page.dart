import 'package:api_project/api_sevieces.dart';
import 'package:flutter/material.dart';
import 'dart:convert';

import 'package:http/http.dart' as http;

class Qoutes extends StatefulWidget {
  const Qoutes({super.key});

  @override
  State<Qoutes> createState() => _QoutesState();
}

class _QoutesState extends State<Qoutes> {
  @override
  void initState() {
    super.initState();
    getdata();
  }

  List<Map<String, dynamic>> qoutes = [];

  void getdata() async {
    try {
      final url = Uri.parse('https://dummyjson.com/quotes');
      final respons = await http.get(url);
      if (respons.statusCode == 200) {
        final data = jsonDecode(respons.body);
        List<dynamic> currentData = data['quotes'];

        setState(() {
          qoutes = List<Map<String, dynamic>>.from(currentData);
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("My Qoutes"),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: qoutes.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(3.0),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(qoutes[index]['quote']),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(qoutes[index]['author']),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
