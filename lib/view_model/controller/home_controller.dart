

import 'package:get/get.dart';
import 'package:news_app/models/home/news_channel_headlines_model.dart';
import 'package:news_app/resources/repository/home/home_repository.dart';

class HomeController extends GetxController{
final _api = HomeRepository();

  var headline = NewsChannelHeadlinesModel().obs;
  var isLoading = true.obs;

// Future<NewsChannelHeadlinesModel> getNewsHeadingApi()async{
//   final response = await _api.getNewsHeadingApi();
//   return response;
// }
 Future<void> getNewsHeadingApi ({String source = 'bbc-news'})async{
   try{
     isLoading.value=true;
     final response = await _api.getNewsHeadingApi(source);
    headline.value = response;
   }finally{
     isLoading.value = false;
   }
  }

}