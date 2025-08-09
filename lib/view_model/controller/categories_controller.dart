

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:news_app/models/category/categories_news_model.dart';
import 'package:news_app/resources/repository/category/categories_repository.dart';

class CategoriesController extends GetxController{
  final _api = CategoriesRepository();
  //ScrollController scrollController = ScrollController();
  var typeOfCategory = CategoriesNewsModel().obs;
  RxBool isLoading = true.obs;
  // int page = 1;
  // final int limit = 7;
  // RxBool hasMore = true.obs;

  // @override
  // void onInit() {
  //   super.onInit();
  //   getNewsCategory();  // Initial fetch
  //   scrollController.addListener(() {
  //     if (scrollController.position.pixels >= scrollController.position.maxScrollExtent &&
  //         !isLoading.value &&
  //         hasMore.value) {
  //       getNewsCategory();
  //     }
  //   });
  // }

  void getNewsCategory({String category = 'general'})async{
    try{
      isLoading.value=true;
      final response = await _api.getNewsCategory(category);
      typeOfCategory.value= response;
    }finally{
      isLoading.value=false;
    }
  }
}