import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class TodoApp extends StatefulWidget {
  const TodoApp({super.key});

  @override
  State<TodoApp> createState() => _TodoAppState();
}

class _TodoAppState extends State<TodoApp> {
  Future<List<dynamic>> getTodos() async {
    final url = Uri.parse("https://dummyjson.com/todos");
    final Response = await http.get(url);

    if (Response.statusCode == 200) {
      final data = jsonDecode(Response.body);
      return data['todos'];
    }
    return getTodos();
  }

  late Future<List<dynamic>> todoList;

  @override
  void initState() {
    super.initState();
    todoList = getTodos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: true,
        title: Text('Api To'),
      ),
      body: FutureBuilder(
        future: getTodos(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('${snapshot.error}'));
          }

          final todos = snapshot.data!;
          return ListView.builder(
            itemCount: todos.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Card(
                  child: ListTile(
                    title: Text(todos[index]["todo"]),
                    subtitle: Text('User ID: ${todos[index]['todo']}'),
                    trailing: Icon(
                      todos[index]['completed']
                          ? Icons.check_circle
                          : Icons.circle,
                      color: todos[index]['completed']
                          ? Colors.green
                          : Colors.blue,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
