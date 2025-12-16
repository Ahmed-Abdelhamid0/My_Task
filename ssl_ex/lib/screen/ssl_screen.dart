
import 'package:flutter/material.dart';
import 'package:ssl_ex/api_service.dart';

class SSLScreenExample extends StatefulWidget {
  const SSLScreenExample({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _SSLScreenExampleState createState() => _SSLScreenExampleState();
}

class _SSLScreenExampleState extends State<SSLScreenExample> {
  final ApiService _apiService = ApiService.getInstance();
  String _response = '';

  void _fetchData() async {
    try {
      var response = await _apiService.fetchData('https://fakestoreapi.com/products'); // Replace with your API endpoint
      setState(() {
        _response = response.data.toString();
      });
    } catch (e) {
      setState(() {
        _response = 'Error: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('SSL Pinning Example'),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: 
             [
              ElevatedButton(
                onPressed: _fetchData,
                child: Text('Fetch Data'),
              ),
              SizedBox(height: 20),
              Text(_response),
            ],
          ),
        ),
      ),
    );
  }
}