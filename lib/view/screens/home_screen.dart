
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:news_app/resources/routes/routes_name.dart';
import 'package:news_app/view/screens/categories_screen.dart';
import 'package:news_app/view/screens/pagination_screen.dart';
import 'package:news_app/view_model/controller/home_controller.dart';

import '../../view_model/controller/categories_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
enum FilterList { bbcNews , aryNews , abcNews ,australianFinance ,business, cryptocoins ,cnn , entertainment,aljazeera}
class _HomeScreenState extends State<HomeScreen> {
  FilterList? selectedMenu ;
  
  final HomeController homeController = Get.put(HomeController());
  CategoriesController categoriesController = Get.put(CategoriesController());
  @override
  void initState() {
    super.initState();
    homeController.getNewsHeadingApi();
    categoriesController.getNewsCategory();
  }
  @override
  final format = DateFormat('MMMM dd, yyyy');
  String name = 'bbc-news';

  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height*1;
    final width = MediaQuery.sizeOf(context).width*1;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(onPressed: (){
          Get.toNamed(RoutesName.categoriesScreen);
        //  Get.to(()=>CategoriesScreen());
        },
            icon: Image.asset('assets/images/category.png',
            height: 30,width: 30,
            )),
        actions: [
          IconButton(onPressed: (){
            Get.toNamed(RoutesName.paginationScreen);
           // Get.to(()=>PaginationScreen());
          }, icon: Text('Pagination')),
          PopupMenuButton(
            icon: Icon(Icons.more_vert,color: Colors.black,),
            initialValue: selectedMenu,
            onSelected: (FilterList item){
              if(FilterList.bbcNews.name==item.name){
                name = 'bbc-news';
              }
              if(FilterList.aryNews.name==item.name){
                name = 'ary-news';
              }
              if(FilterList.abcNews.name==item.name){
                name = 'abc-news';
              }
              if(FilterList.cnn.name==item.name){
                name = 'cnn';
              }
              if(FilterList.australianFinance.name==item.name){
                name = 'australian-financial-review';
              }
              if(FilterList.business.name==item.name){
                name = 'business-insider';
              }
              if(FilterList.entertainment.name==item.name){
                name = 'entertainment-weekly';
              }
              if(FilterList.cryptocoins.name==item.name){
                name = 'crypto-coins-news';
              }
              homeController.getNewsHeadingApi(source: name);
             // setState(() {
             //   selectedMenu=item;
             // });
            },
            itemBuilder: (context) => <PopupMenuEntry<FilterList>>[
            PopupMenuItem<FilterList>(
                value: FilterList.bbcNews,
                child: Text('BBC News')),
              PopupMenuItem<FilterList>(
                  value: FilterList.aryNews,
                  child: Text('Ary News')),
              PopupMenuItem<FilterList>(
                  value: FilterList.abcNews,
                  child: Text('Abc-news')),
              PopupMenuItem<FilterList>(
                  value: FilterList.cnn,
                  child: Text('CNN-news')),
              PopupMenuItem<FilterList>(
                  value: FilterList.australianFinance,
                  child: Text('Australian Finance')),
              PopupMenuItem<FilterList>(
                  value: FilterList.business,
                  child: Text('Business Insider')),
              PopupMenuItem<FilterList>(
                  value: FilterList.cryptocoins,
                  child: Text('Crypto Coins')),
              PopupMenuItem<FilterList>(
                  value: FilterList.entertainment,
                  child: Text('Entertainment Weekly')),
          ],)
        ],
        centerTitle: true,
        title: Text('News',style: GoogleFonts.poppins(fontSize: 24,fontWeight: FontWeight.w700),),
      ),
      body: ListView(
        children: [
          SizedBox(height: height*0.55,width: width,
          child:
          Obx((){
            if(homeController.isLoading.value){
              return Center(child: SpinKitCircle(
                color: Colors.blue,
                size: 50.0,
              ),);
            }else{
              return ListView.builder(
                //shrinkWrap: true,
                //physics: NeverScrollableScrollPhysics(),
                scrollDirection: Axis.horizontal,
                itemCount: homeController.headline.value.articles!.length,
                itemBuilder: (context, index) {
                  var data = homeController.headline.value.articles![index];
                  DateTime dateTime = DateTime.parse(data.publishedAt.toString());
               return SizedBox(
                 child: Stack(
                   alignment: Alignment.center,
                   children: [
                     Container(height: height*0.6,width: width*0.9,
                       child:Padding(
                         padding:  EdgeInsets.symmetric(
                           horizontal: height*0.02,
                         ),
                         child: ClipRRect(
                           borderRadius: BorderRadius.circular(20),
                           child:
                           data.urlToImage != null && data.urlToImage!.isNotEmpty?
                           CachedNetworkImage(
                             imageUrl: data.urlToImage.toString(),
                             fit: BoxFit.cover,
                             placeholder: (context, url) => spinkit2,
                             errorWidget: (context, url, error) => Icon(Icons.error,color: Colors.red,),
                           ):Icon(Icons.broken_image, size: 50, color: Colors.grey),
                         ),
                       ),
                     ),
                     Positioned(
                       bottom: 20,
                       child: Card(
                         elevation: 5,
                         color: Colors.white,
                         shape: RoundedRectangleBorder(
                           borderRadius: BorderRadius.circular(15),
                         ),
                         child: Padding(
                           padding: const EdgeInsets.all(15.0),
                           child: Container(
                             alignment: Alignment.bottomCenter,
                             height: height*0.18,
                             child: Column(
                               mainAxisAlignment: MainAxisAlignment.center,
                               crossAxisAlignment: CrossAxisAlignment.center,
                               children: [
                                Container(width: width*0.7,
                                  child: Text(data.title.toString(),
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.poppins(fontSize: 17,fontWeight: FontWeight.w700),) ,
                                ),
                                 Spacer(),
                                 Container(width: width*0.7,
                                   child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                   children: [
                                       Expanded(
                                         child: Text(data.source!.name.toString(),
                                                                            maxLines: 2,
                                                                            overflow: TextOverflow.ellipsis,
                                                                            style: GoogleFonts.poppins(fontSize: 13,fontWeight: FontWeight.w600),),
                                       ),
                               Text(format.format(dateTime),
                                 maxLines: 2,
                                 overflow: TextOverflow.ellipsis,
                                 style: GoogleFonts.poppins(fontSize: 12,fontWeight: FontWeight.w500),)
                                   ],
                                 ),)
                           ],),),
                         ),
                       ),
                     )
                   ],
                 ),
               );
              },);
            }
          }
          ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Obx((){
              if(categoriesController.isLoading.value){
                return Center(child: SpinKitCircle(
                  color: Colors.blue,
                  size: 50.0,
                ),);
              }else{
                return ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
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
                            child: data.urlToImage != null && data.urlToImage!.isNotEmpty?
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
    );
  }
}

const spinkit2 = SpinKitFadingCircle(
  color: Colors.amber,
  size: 50.0,
);