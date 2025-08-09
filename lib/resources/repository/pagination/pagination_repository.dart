



import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:news_app/models/pagination/user_model.dart';

import '../../../models/home/news_channel_headlines_model.dart';

class PaginationRepository {

  static const String baseUrl = 'https://jsonplaceholder.typicode.com/posts';
  Future<List<UserModel>> getUserApi(int page , int limit)async{
    final response = await http.get(Uri.parse('$baseUrl?_page=$page&_limit=$limit'),
    headers: {
      'User-Agent': 'Mozilla/5.0 (compatible; FlutterApp/1.0)',
      'Accept': 'application/json',
    }
    );
    if (kDebugMode) {
      print('Page: $page, Status: ${response.statusCode}');
      print('Body: ${response.body}');
    }
    if(response.statusCode==200){
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((e)=>UserModel.fromJson(e)).toList();
    }else{
      throw Exception('ERROR');
    }

  }
}