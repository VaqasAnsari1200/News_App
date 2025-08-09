import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_app/resources/routes/routes_name.dart';

import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}
class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 5),(){
      Get.offNamed(RoutesName.homeScreen);
    // Get.off(()=>HomeScreen());
    });
  }
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height*1;
    final width = MediaQuery.of(context).size.width*1;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Splash Screen'),
      ),
      body: Container(child:
        Column(mainAxisAlignment: MainAxisAlignment.center,
          children: [
          Image.asset('assets/images/splashimageone.png',
          fit: BoxFit.cover,
            height: height*0.5,
            width: width*1,
          ),
            SizedBox(height: height*0.04,),
            Text('TOP HEADLINES',style: GoogleFonts.anton(letterSpacing: 0.6,color: Colors.grey.shade700),),
            SizedBox(height: height*0.04,),
            SpinKitChasingDots(
              color: Colors.blue,
              size: 40,
            )
        ],),),
    );
  }
}
