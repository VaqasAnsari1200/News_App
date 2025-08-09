

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:news_app/models/pagination/user_model.dart';
import 'package:news_app/resources/repository/pagination/pagination_repository.dart';

class PaginationController extends GetxController{
  ScrollController scrollController = ScrollController();
  final _api = PaginationRepository();
  var userData = <UserModel>[].obs;
  //RxList<dynamic >  userdata= [].obs;
  RxBool isLoading = false.obs;
  int page = 1;
  final int limit = 10;
  RxBool hasMore = true.obs;


  @override
  void onInit() {
    super.onInit();
    getNewUserData();  // Initial fetch
    scrollController.addListener(() {
      if (scrollController.position.pixels >= scrollController.position.maxScrollExtent &&
          !isLoading.value &&
          hasMore.value) {
        getNewUserData();
      }
    });
  }


  Future<void> getNewUserData() async {
    if(isLoading.value || !hasMore.value) return;
    isLoading.value=true;
    try{
     List<UserModel> response = await _api.getUserApi(page,limit);
      if(response.isEmpty){
      hasMore.value = false;
      }else{
        userData.addAll(response);
        page ++ ; //increment the page page for the next fetch
      }


    }catch(e){
      print('Errorrrr : $e');
    }finally{
      isLoading.value=false;
      //isFirstLoad.value = false;
    }
  }


 //  void paginateTask(){
 // scrollController.addListener(() {
 //     if (scrollController.position.pixels == scrollController.position.maxScrollExtent && isLoading.value) {
 //       getNewUserData();
 //       page++;
 //     }
 //   });
 //  }
}