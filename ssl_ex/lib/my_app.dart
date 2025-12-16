
import 'package:flutter/material.dart';
import 'package:ssl_ex/screen/ssl_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SSL Pinning Example',
      home: SSLScreenExample(),
    );
  }
}

