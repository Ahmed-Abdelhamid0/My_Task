import 'package:flavor_mock_ex/user_list.dart';
import 'package:flutter/material.dart';


class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    // print(ENVs.test);
    // print(ENVs.isDev);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flavor Example',
      home: UserList(),
    );
  }
}
