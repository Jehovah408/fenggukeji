import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';

final dio = Dio(
  BaseOptions(
    baseUrl: 'https://api.new.beevalley.top/api',
    connectTimeout: Duration(seconds: 5),
    receiveTimeout: Duration(seconds: 5),
    
    )
);



