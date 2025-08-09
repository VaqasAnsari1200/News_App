

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:news_app/view_model/controller/categories_controller.dart';

import 'home_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  CategoriesController categoriesController = Get.put(CategoriesController());
  final format = DateFormat('MMMM,dd,yyyy');
  String categoryName = 'General';
  List<String> categoriesList =[
    'General' , 'Entertainment' , 'Health', 'Sports' , 'Business' , 'Technology'
  ];
  @override
  void initState() {
    super.initState();
    categoriesController.getNewsCategory();
  }
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height*1;
    final width = MediaQuery.sizeOf(context).width*1;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Categories'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            SizedBox(height: 50,
            child: Obx((){
              if(categoriesController.isLoading.value){
                return Center(child: CircularProgressIndicator(),);
              }else{
                return ListView.builder(scrollDirection: Axis.horizontal,
                  itemCount: categoriesList.length,
                  itemBuilder: (context, index) {
                  return InkWell(
                    onTap: (){
                      categoryName = categoriesList[index];
                      categoriesController.getNewsCategory(category: categoryName.toLowerCase());
                      setState(() {});
                      // categoryName = categoriesList[index];
                      // setState(() {
                      // });
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: Container(decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color:  categoryName == categoriesList[index] ?Colors.blue: Colors.grey
                      ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Center(child: Text(categoriesList[index].toString(),
                          style: GoogleFonts.poppins(fontSize: 13,color: Colors.white),)),
                        ),),
                    ),
                  );
                },);
              }
            }),),
        SizedBox(height: 20,),
        Expanded(
          child: Obx((){
            if(categoriesController.isLoading.value){
              return Center(child: SpinKitCircle(
                color: Colors.blue,
                size: 50.0,
              ),);
            }else{
              return ListView.builder(
                scrollDirection: Axis.vertical,
                itemCount: categoriesController.typeOfCategory.value.articles!.length,
                itemBuilder: (context, index) {
                  var data = categoriesController.typeOfCategory.value.articles![index];
                  DateTime dateTime = DateTime.parse(data.publishedAt.toString());
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: data.urlToImage != null && data.urlToImage!.isNotEmpty ?
                          CachedNetworkImage(
                            imageUrl: data.urlToImage.toString(),
                            fit: BoxFit.cover, height : height *0.18, width : width*0.3,
                            placeholder: (context, url) => spinkit2,
                            errorWidget: (context, url, error) => Icon(Icons.error,color: Colors.red,),
                          ) : Icon(Icons.broken_image, size: 50, color: Colors.grey),
                        ),
                        Expanded(child: Container(height: height*0.18,padding: EdgeInsets.only(left: 15),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Column(
                            children: [
                              Text(data.title.toString(),maxLines: 3,
                                style: GoogleFonts.poppins(fontSize: 15,color: Colors.black54,fontWeight: FontWeight.w700),),
                              Spacer(),
                              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                Expanded(
                                  child: Text(data.source!.name.toString(),
                                    style: GoogleFonts.poppins(fontSize: 13,color: Colors.black54,fontWeight: FontWeight.w600),),
                                ),
                                Text(format.format(dateTime),
                                  style: GoogleFonts.poppins(fontSize: 15,color: Colors.black54,fontWeight: FontWeight.w500),),
                              ],)
                            ],
                          ),
                        ),))
                      ],
                    ),
                  ) ;
          
                },) ;
            }
          }),
        )
          ],
        ),
      ),
    );
  }
}
