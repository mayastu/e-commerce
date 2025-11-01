import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled6/ui/DeliveryAppInfoWidget.dart';
import '../Models/showProModel.dart';
import '../Widgets/items.dart';
import 'package:untitled6/ui/Cart.dart';

import '../generated/l10n.dart';
import 'NavBar.dart';
import 'Products.dart';

class itemList extends StatefulWidget {
  final int id;
  const itemList({super.key, required this.id});

  @override
  State<itemList> createState() => _itemListState();
}

class _itemListState extends State<itemList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (BuildContext context) {
                return ProductsSearch(ID: widget.id);
              },
            ),
          );
        },
        backgroundColor: Color(0xff845162), // Button background color
        foregroundColor: Colors.white, // Icon color
        child: Icon(Icons.search),
      ),
      backgroundColor: Color(0xffE3B6B1),
        appBar: AppBar(
          iconTheme: IconThemeData(color: Colors.white),
          elevation: 0,
          backgroundColor: Colors.transparent,
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xff150016), Color(0xff845162)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          title: Text(
            S.of(context).Items,
            style: TextStyle(
              fontFamily: 'Georgia',
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          actions: [IconButton(icon: Icon(Icons.shopping_cart,color: Colors.white,),onPressed: (){ setState(() {
      Navigator.push(context, MaterialPageRoute(
          builder: (BuildContext context) {
            return HomeScreen( Index: 2,); }));
    });}, ),
    ],
        ),
     body:  FutureBuilder(
       future: showPro(catId: widget.id),
       builder: (context, snapshot) {
         if (snapshot.connectionState == ConnectionState.waiting) {
           return Scaffold(
             backgroundColor: Color(0xFFE3B6B1),
             body: const Center(
               child: CircularProgressIndicator(
                 color: Color(0xff845162),
               ),
             ),
           );
         } else if (snapshot.hasError) {
           return Text(' ${S.of(context).Error+snapshot.error.toString()}');
         } else if (snapshot.hasData) {
           ShowProduct? product = snapshot.data as ShowProduct?;
           return Center(
             child: ListView.builder(
               itemCount: product?.products.length ?? 0,
               itemBuilder: (context, index) {
                 if(product!.products[index].productCategoryId==widget.id) {
                   return ItemWidget(Name: product.products[index].translatedName, Details: "    ", ID: product.products[index].id, Number: product.products[index].productCategory.translatedName,isFav: product.products[index].isFavorite);
                 }
               },
             ),
           );
         } else {
           return Text(S.of(context).NoData);
         }
       },
     ),
    );
  }
}

Future<ShowProduct?> showPro({required int catId}) async {
  final Dio _dio = Dio();
  String? token = await getTokenFromPrefs();
  var options = Options(headers: {'Authorization': 'Bearer $token'});
  try {
    Response response = await _dio.get( options: options,
      'http://10.0.2.2:8000/api/user/$catId/products',
    );
    print("Request successful");
    print(response.data.toString());
    if (response.statusCode == 200) {
      return ShowProduct.fromJson(response.data);
    }
  } catch (e) {
    print("Error: $e");
  }
  return null;
}

Future<Response?> addToFav(
    {required int product_id}) async {
  var dio = Dio();
  String? token = await getTokenFromPrefs();
  print(token);
  try {
    var options = Options(headers: {'Authorization': 'Bearer $token'});
    String url = "http://10.0.2.2:8000/api/user/favorites?product_id=$product_id";
    var response = await dio.post(url,
        options: options);
    if (response.statusCode == 200) {
      print(response.statusCode.toString());
      print(response.data.toString());
    } else {
      print("An unexpected error occurred: ${response.statusCode}");
      print("Response data: ${response.data}");
    }
  } catch (e) {
    print("Exception occurred: $e");
  }

  return null;
}

Future<String?> getTokenFromPrefs() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  return prefs.getString('token');
}
bool isArabic(){
  return Intl.getCurrentLocale() == 'ar';
}
