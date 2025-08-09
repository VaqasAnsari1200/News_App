

import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:news_app/models/category/categories_news_model.dart';

class CategoriesRepository {


  Future<CategoriesNewsModel> getNewsCategory(String category)async{
    final response = await http.get(Uri.parse('https://newsapi.org/v2/everything?q=${category}&apiKey=9404a1ef98d348c1a7137089d4aa9f7e'));
    if(kDebugMode){
      print(response.body);
    }
    if(response.statusCode==200){
      final data = jsonDecode(response.body);
      return CategoriesNewsModel.fromJson(data);
    }else{
      throw Exception('ERROR');
    }

  }
}