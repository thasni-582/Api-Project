import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class CreadUi extends StatefulWidget {
  const CreadUi({super.key});

  @override
  State<CreadUi> createState() => _CreadUiState();
}

class _CreadUiState extends State<CreadUi> {
  List<dynamic> cread = [];

  void getData() async {
    final url = Uri.parse('https://crud-backend-6t6r.onrender.com/api/get');
    final respons = await http.get(url);
    if (respons.statusCode == 200) {
      List<dynamic> data = jsonDecode(respons.body);
      if (data != null) {
        setState(() {
          cread = data;
        });
      }
    }
  }

  @override
  void initState() {
    getData();
    super.initState();
  }

  void createData(String title, description) async {
    final url = Uri.parse('https://crud-backend-6t6r.onrender.com/api/post');
    final respons = await http.post(
      url,
      body: {"title": title, "description": description},
      headers: {"Content-Type": "application/json"},
    );

    if (respons.statusCode == 201) {
      List<dynamic> data = jsonDecode(respons.body);
      if (data != null) {
        setState(() {
          cread = data;
        });
      }
    }
  }

  final titlController = TextEditingController();
  final descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        child: Text('Add'),
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text('Cancel'),
                  ),
                  TextButton(onPressed: () {}, child: Text('Ok')),
                ],
                content: Column(
                  children: [
                    TextFormField(
                      controller: titlController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      controller: descriptionController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
      appBar: AppBar(
        title: Text('Cread Api'),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: ListView.builder(
        itemCount: cread.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(cread[index]['title']),
            subtitle: Text(cread[index]['description']),
          );
        },
      ),
    );
  }
}
