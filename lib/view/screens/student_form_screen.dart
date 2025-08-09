import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:news_app/view/screens/login_screen.dart';
import 'package:news_app/view_model/controller/student_controller.dart';

class StudentFormScreen extends StatefulWidget {
  const StudentFormScreen({super.key});

  @override
  State<StudentFormScreen> createState() => _StudentFormScreenState();
}

class _StudentFormScreenState extends State<StudentFormScreen> {
  StudentController studentController = Get.put(StudentController());
  @override
  void initState() {
    super.initState();
    studentController.getStudentData(studentController.studentIDController.text);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12,top: 10,bottom: 10),
            child: IconButton(onPressed: (){
              Get.to(()=>LoginScreen());
            }, icon: Text('Login Apis')),
          )
        ],
      title: Text('Apis'),
      centerTitle: true,
    ),
    body: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: ListView(
        children: [
          TextFormField(
            controller: studentController.nameController,
            decoration: InputDecoration(
                hintText: 'Enter Name',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
              )
            ),
          ),
          SizedBox(height: 20,),
          TextFormField(
            controller: studentController.emailController,
            decoration: InputDecoration(
                hintText: 'Enter Email',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                )
            ),
          ),
          SizedBox(height: 20,),
          TextFormField(
            controller: studentController.genderController,
            decoration: InputDecoration(
                hintText: 'Enter Gender',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                )
            ),
          ),
          SizedBox(height: 20,),
          TextFormField(
            controller: studentController.statusController,
            decoration: InputDecoration(
                hintText: 'Enter Status',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                )
            ),
          ), SizedBox(height: 20,),
          TextFormField(
            controller: studentController.studentIDController,
            decoration: InputDecoration(
                hintText: 'Enter Id',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                )
            ),
          ),
          SizedBox(height: 20,),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              backgroundColor: Colors.blue.shade100,
            ),
              onPressed: (){
                studentController.getStudentData(studentController.studentIDController.text);
              }, child: Text('Get Data')),
          SizedBox(height: 20,),
          ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                backgroundColor: Colors.blue.shade100,
              ),
              onPressed: (){
                studentController.updateStudentData(studentController.studentIDController.text);
              }, child: Text('Update Data')),
          SizedBox(height: 20,),
          ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                backgroundColor: Colors.blue.shade100,
              ),
              onPressed: (){
                studentController.getStudentData(studentController.studentIDController.text);
              }, child: Text('Delete Data')),
        ],
      ),
    ),
    );
  }
}
