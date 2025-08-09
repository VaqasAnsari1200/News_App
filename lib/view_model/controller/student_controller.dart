

import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:news_app/models/student/student_model.dart';

import '../../resources/repository/student/student_repository.dart';

class StudentController extends GetxController{
  final _api = StudentRepository();

  var studentData = StudentModel().obs;
  var isLoading = true.obs;

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController genderController = TextEditingController();
  TextEditingController statusController = TextEditingController();
  TextEditingController studentIDController = TextEditingController();

  void getStudentData(String studentId)async{
    isLoading.value=true;
    try{
      final response = await _api.getStudentApi(studentId);
      studentData.value= response;
      // Set the controller values
      nameController.text = response.name ?? '';
      emailController.text = response.email ?? '';
      genderController.text = response.gender ?? '';
      statusController.text = response.status ?? '';
      studentIDController.text = response.id.toString();
    }catch(e){
      print('Error fetching student: $e');
    }finally{
      isLoading.value=false;
    }
  }

  updateStudentData(String studentId)async{
    isLoading.value=true;
    try{
      final response = await _api.updateStudentApi(studentId);
      studentData.value= response;
    }catch(e){
      print('Error fetching student: $e');
    }finally{
      isLoading.value=false;
    }
  }

  deleteStudentData()async{

  }
}