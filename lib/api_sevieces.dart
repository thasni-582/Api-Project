import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiServieces {
  List<Map<String, dynamic>> qoutes = [];

  void getdata() async {
    final url = Uri.parse('https://dummyjson.com/quotes');
    final respons = await http.get(url);
    if (respons.statusCode == 200) {
      final data = jsonDecode(respons.body);
      List<dynamic> currentData = data['quotes'];
      if (currentData != null) {
        qoutes = List.from(currentData);
      }
    }
  }
}
