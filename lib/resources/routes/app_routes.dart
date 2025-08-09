

import 'package:get/get.dart';
import 'package:news_app/resources/routes/routes_name.dart';
import 'package:news_app/view/screens/categories_screen.dart';
import 'package:news_app/view/screens/home_screen.dart';
import 'package:news_app/view/screens/login_screen.dart';
import 'package:news_app/view/screens/pagination_screen.dart';
import 'package:news_app/view/screens/splash_screen.dart';
import 'package:news_app/view/screens/student_form_screen.dart';

class AppRoutes {

 static appRoutes ()=>[
   GetPage(
       name: RoutesName.splashScreen,
       page: ()=>SplashScreen(),
       transitionDuration: Duration(milliseconds: 200),
       transition: Transition.leftToRightWithFade,
   ),
   GetPage(
     name: RoutesName.homeScreen,
     page: ()=>HomeScreen(),
     transitionDuration: Duration(milliseconds: 200),
     transition: Transition.leftToRightWithFade,
   ),
   GetPage(
     name: RoutesName.categoriesScreen,
     page: ()=>CategoriesScreen(),
     transitionDuration: Duration(milliseconds: 200),
     transition: Transition.leftToRightWithFade,
   ),
   GetPage(
     name: RoutesName.paginationScreen,
     page: ()=>PaginationScreen(),
     transitionDuration: Duration(milliseconds: 200),
     transition: Transition.leftToRightWithFade,
   ),
   GetPage(
     name: RoutesName.apis,
     page: ()=>StudentFormScreen(),
     transitionDuration: Duration(milliseconds: 200),
     transition: Transition.leftToRightWithFade,
   ),
   GetPage(
     name: RoutesName.loginScreen,
     page: ()=>LoginScreen(),
     transitionDuration: Duration(milliseconds: 200),
     transition: Transition.leftToRightWithFade,
   ),
 ];
}