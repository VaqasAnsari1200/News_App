

import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:news_app/models/home/news_channel_headlines_model.dart';
import 'package:news_app/resources/utility/app_url.dart';

class HomeRepository {

  Future<NewsChannelHeadlinesModel> getNewsHeadingApi(String source)async{
    final response = await http.get(Uri.parse('https://newsapi.org/v2/top-headlines?sources=${source}&apiKey=9404a1ef98d348c1a7137089d4aa9f7e'));
    if(kDebugMode){
      print(response.body);
    }
    if(response.statusCode==200){
      final data = jsonDecode(response.body);
      return NewsChannelHeadlinesModel.fromJson(data);
    }else{
      throw Exception('ERROR');
    }

  }
}