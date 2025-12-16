import 'dart:convert';
import 'package:flavor_mock_ex/api_function.dart';
import 'package:flavor_mock_ex/flavors.dart';
import 'package:flutter/services.dart';

import 'model.dart';

 Future <List<Model>> getUsers() async {
  if(ENVs.isMockDev){
    final String path ='assets/dev.json';
    final String response = await rootBundle.loadString(path);
    final List<dynamic> data = json.decode(response);
    return data.map((json) => Model.fromJson(json)).toList();
  }else{
    return fetchUsers();
  }

}