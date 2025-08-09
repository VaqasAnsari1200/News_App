

import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:news_app/models/student/student_model.dart';

class StudentRepository {
  // var token = '71ea3311d19be165967b245ce865a1255cd018b24478dbaaae33fb514dc9d28a';
  // try{
  // var headers = {
  // 'Content-Type' : 'application/json',
  // 'Accept' : 'application/json',
  // 'Authorization' : 'Bearer $token',
  // };
  // }

  Future<StudentModel> getStudentApi(String studentId)async{
    final response = await http.get(Uri.parse('https://gorest.co.in//public/v2/users/${studentId}'),
    headers: {
      'Content-Type' : 'application/json',
      'Accept' : 'application/json',
      'Authorization' : 'Bearer 71ea3311d19be165967b245ce865a1255cd018b24478dbaaae33fb514dc9d28a'
    }
    );
    if(kDebugMode){
      print(response.body);
    }
    if(response.statusCode==200){
      final data = jsonDecode(response.body);
      return StudentModel.fromJson(data);
    }else{
      throw Exception('ERROR');
    }

  }

  Future<StudentModel> updateStudentApi(
       String studentId,
      //  String name,
      //  String email,
      //  String gender,
      //  String status,
      )async{
    final response = await http.put(Uri.parse('https://gorest.co.in/public/v2/users/${studentId}'),
        headers: {
          'Content-Type' : 'application/json',
          'Accept' : 'application/json',
          'Authorization' : 'Bearer 71ea3311d19be165967b245ce865a1255cd018b24478dbaaae33fb514dc9d28a'
        },
      // body: jsonEncode({
      //   'name': name,
      //   'email': email,
      //   'gender': gender,
      //   'status': status,
      // }),
    );
    if(kDebugMode){
      print(response.body);
    }
    if(response.statusCode==200){
      final data = jsonDecode(response.body);
      return StudentModel.fromJson(data);
    }else{
      throw Exception('ERROR');
    }

  }
}