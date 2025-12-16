import 'dart:convert';
import 'package:flavor_mock_ex/model.dart';
import 'package:http/http.dart' as http;

Future<List<Model>> fetchUsers() async {
   final url = Uri.parse('https://fakestoreapi.com/products');

   final response = await http.get(url);

  if (response.statusCode == 200) {
    final List data = jsonDecode(response.body);
    return data.map((json) => Model.fromJson(json)).toList();
  } else {
    throw Exception('Failed to load users');
  }
}
