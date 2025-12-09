import 'package:api_project/Api_Todo_App/todo.dart';
import 'package:api_project/api_cread/cread_ui.dart';
import 'package:api_project/product_api/product_api.dart';
import 'package:api_project/qotes_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: ProductApi(),
    );
  }
}
