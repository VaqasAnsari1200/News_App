

import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class LoginController extends GetxController{

  final loginController = TextEditingController().obs;
  final passwordController = TextEditingController().obs;
  RxBool isLoading = false.obs;

  void loginApi()async{
    isLoading.value=true;
  try{
    final response = await http.post(Uri.parse('https://reqres.in/api/login'),
        headers: {
          'x-api-key' : 'reqres-free-v1',
        },
        body: {
          "email": loginController.value.text,
          "password": passwordController.value.text,
        } );
    var data = jsonDecode(response.body);
    print(response.statusCode);
    print(data);
    if(response.statusCode==200){
      isLoading.value=false;
      Get.snackbar('Login Successfully','Congratulations');
    }else{
      isLoading.value=false;
       Get.snackbar('Login Failed',data['error']);
    }
  }catch(e){
    isLoading.value=false;
    Get.snackbar('Exception', e.toString());
  }
  }
}