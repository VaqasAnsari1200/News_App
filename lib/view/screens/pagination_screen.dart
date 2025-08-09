import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:news_app/view/screens/student_form_screen.dart';
import 'package:news_app/view_model/controller/pagination_controller.dart';

import '../../resources/routes/routes_name.dart';

class PaginationScreen extends StatefulWidget {
  const PaginationScreen({super.key});

  @override
  State<PaginationScreen> createState() => _PaginationScreenState();
}
class _PaginationScreenState extends State<PaginationScreen> {
  PaginationController paginationController = Get.put(PaginationController());
 // ScrollController scrollController = ScrollController();
  List<String> items=['1','2','3'];
  Future refresh ()async{
    setState(() {
      items=['4','5','6'];
    });
  }
  @override
  void initState() {
    super.initState();
    //paginationController.isLoading.value = false;
    paginationController.getNewUserData();
    // scrollController.addListener(() {
    //   if (scrollController.position.pixels >= scrollController.position.maxScrollExtent && !paginationController.isLoading.value) {
    //     paginationController.getNewUserData();
    //   }
    // });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [IconButton(onPressed: (){
          Get.toNamed(RoutesName.apis);
          //Get.to(()=>StudentFormScreen());
        }, icon: Text('Apis'))],
        centerTitle: true,
        title: Text('Pagination'),
      ),
      body: RefreshIndicator(
        onRefresh: refresh,
        child: Column(children: [
          Expanded(
            child: Obx((){
              if (paginationController.userData.isEmpty) {
                return paginationController.isLoading.value
                    ? Center(child: CircularProgressIndicator())
                    : Center(child: Text("No data available"));
              }
              else{
                return
                  ListView.builder(
                    controller: paginationController.scrollController,
                    itemCount: paginationController.userData.length + (paginationController.hasMore.value ?1:0),
                    itemBuilder: (context, index) {
                      if(index==paginationController.userData.length){
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: Center(child: CircularProgressIndicator(),),
                        );
                      }
                      var data = paginationController.userData[index];
                    return Card(
                      child: ListTile(
                        title: Text(data.title.toString()),
                        subtitle: Text(data.body.toString()),
                        trailing: Text(data.id.toString()),
                      ),
                    );
                  },);
              }
            }),
          )
        ],),
      ),
    );
  }
}
