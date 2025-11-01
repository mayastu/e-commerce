import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Models/CategoryModel.dart';
import '../Widgets/Cat.dart';
import '../Widgets/mainCat.dart';
import '../generated/l10n.dart';
import 'NavBar.dart';
import 'Products.dart';

class Categories extends StatefulWidget {
 final int ID;
  const Categories({super.key,required this.ID});

  @override
  State<Categories> createState() => _CategoriesState();
}

class _CategoriesState extends State<Categories> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffE3B6B1),
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        actions: [IconButton(icon: Icon(Icons.shopping_cart,color: Colors.white,),onPressed: (){ setState(() {
          Navigator.push(context, MaterialPageRoute(
              builder: (BuildContext context) {
                return HomeScreen( Index: 2,); }));
        });}, ),],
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
          S.of(context).Categories,
          style: TextStyle(
            fontFamily: 'Georgia',
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body:FutureBuilder(
        future: showCat(vendorId: widget.ID),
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
            return Text(S.of(context).Error+snapshot.error.toString());
          } else if (snapshot.hasData) {
            CategoryModel? Cate = snapshot.data as CategoryModel?;
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 2,
                  mainAxisSpacing: 2,
                  childAspectRatio: 0.95,
                ),
                itemCount: Cate?.productCategories.length ?? 0,
                itemBuilder: (context, index) {
                    return Cat(
                    context: context,
                    Name: Cate!.productCategories[index].translatedName,
                    Img: "",
                    ID: Cate.productCategories[index].id,
                  );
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

Future<String?> getTokenFromPrefs() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  return prefs.getString('token');
}

Future<CategoryModel?> showCat({required int vendorId}) async {
  final Dio _dio = Dio();
  String? token = await getTokenFromPrefs();
  var options = Options(headers: {'Authorization': 'Bearer $token'});
  try {
    Response response = await _dio.get( options: options,
      'http://10.0.2.2:8000/api/user/$vendorId/product_categories',
    );
    print("Request successful");
    print(response.data.toString());
    if (response.statusCode == 200) {
      return CategoryModel.fromJson(response.data);
    }
  } catch (e) {
    print("Error: $e");
  }
  return null;
}
