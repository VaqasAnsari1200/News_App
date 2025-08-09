import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:news_app/resources/routes/app_routes.dart';
import 'package:news_app/resources/routes/routes_name.dart';
import 'package:news_app/view/screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      getPages: AppRoutes.appRoutes(),
      //home:SplashScreen(),
    );
  }
}


