import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/services.dart';

class ApiService {
  static Dio dio = Dio();
  static ApiService ?_instance;
  static SecurityContext ? securityContext;

  static ApiService getInstance(){
    if(_instance==null){
    BaseOptions options =BaseOptions(
      receiveDataWhenStatusError: true,
      connectTimeout: Duration(seconds: 10),
    );
    dio.options=options;
    Future.wait([loadCertificate()]);
    HttpClient httpClient =HttpClient(context:  securityContext);
    httpClient.badCertificateCallback=(X509Certificate cer , String host , int port){
      return false;
    };

    (dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient=()=> httpClient;
    
      _instance = ApiService();
    }
    return _instance!;
  }


  static Future<void> loadCertificate()async{
    final ByteData data= await rootBundle.load('assets/fakestoreapi.pem');
    SecurityContext scurityContext =SecurityContext(withTrustedRoots: false);
    scurityContext.setTrustedCertificatesBytes(data.buffer.asUint8List());
    securityContext=scurityContext;
  }

  Future<Response> fetchData(String endpoint) async {
    return await dio.get(endpoint);
  }
}

