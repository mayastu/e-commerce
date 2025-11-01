import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Models/venDetailsModel.dart';
import '../Models/vendorsModel.dart';
import '../Widgets/vendors.dart';
import '../generated/l10n.dart';
import 'NavBar.dart';
import 'VendorsSearch.dart';

class vendors extends StatefulWidget {
  final int ID;
  vendors({super.key, required this.ID});

  @override
  State<vendors> createState() => _vendorsState();
}

class _vendorsState extends State<vendors> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xff845162), // Button background color
        foregroundColor: Colors.white,
        onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (BuildContext context) {
              return SearchVendor(ID: widget.ID);
            },
          ),
        );},
child: Icon(Icons.search),
      ),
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
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xff150016), Color(0xff845162)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: Text(
          S.of(context).Brands,
          style: TextStyle(
            fontFamily: 'Georgia',
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: FutureBuilder(
        future: showVen(mainCatId: widget.ID),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return  Scaffold(
              backgroundColor: Color(0xFFE3B6B1),
              body: const Center(
                child: CircularProgressIndicator(
                  color: Color(0xff845162),
                ),
              ),
            );
          } else if (snapshot.hasError) {
            return Text('Error: ${snapshot.error}');
          } else if (snapshot.hasData) {
            VendorsModel? ven = snapshot.data as VendorsModel?;
            return ListView.builder(
              itemCount: ven?.vendors.length ?? 0,
              itemBuilder: (context, index) {
                if(ven!.vendors[index].mainCategoryId==widget.ID)
                return Padding(
                  padding: const EdgeInsets.only(top: 8.0 ,right: 8,left: 8),
                  child: Vendors(Name: ven!.vendors[index].translatedName, Img: '', context: context, ID: ven.vendors[index].id),
                );
              },
            );
          } else {
            return Text(S.of(context).NoData);
          }
        },
      ),
    );
  }
}

Future<VendorsModel?> showVen({required int mainCatId}) async {
   final Dio _dio = Dio();
    String? token = await getTokenFromPrefs();
    try{
    var options = Options(headers: {'Authorization': 'Bearer $token'});
   Response response = await _dio.get( options: options,
   'http://10.0.2.2:8000/api/user/$mainCatId/vendors',
    );
    print("Request successful");
    print(response.data.toString());
    if (response.statusCode == 200) {
      return VendorsModel.fromJson(response.data);
    }
  } catch (e) {
    print("Error: $e");
  }
  return null;
}

Future<Response?> SearchVendors({required int product_category_id, required String search_text}) async {
  var dio = Dio();
  String? token = await getTokenFromPrefs();
  print(token);
  try {
    var options = Options(headers: {'Authorization': 'Bearer $token'});
    String url = "http://10.0.2.2:8000/api/user/products/search?product_category_id=$product_category_id&search_text=$search_text";
    var response = await dio.post(url, options: options);
    if (response.statusCode == 200) {
      print(product_category_id);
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



