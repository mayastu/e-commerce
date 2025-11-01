import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Models/FavModel.dart';
import '../Models/profileModel.dart';
import '../Models/showProModel.dart';
import '../Widgets/items.dart';
import '../Widgets/itemsInFav.dart';
import '../generated/l10n.dart';

class Favorites extends StatefulWidget {

  @override
  _FavoritesState createState() => _FavoritesState();
}

class _FavoritesState extends State<Favorites> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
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
          S.of(context).Favorite,
          style: TextStyle(
            fontFamily: 'Georgia',
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      backgroundColor: Color(0xffE3B6B1),
    body: FutureBuilder(
      future: showFav(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            backgroundColor: Color(0xFFE3B6B1),
            body: const Center(
              child: CircularProgressIndicator(
                color: Color(0xff845162),
              ),
            ),
          );
        } else if (snapshot.hasError) {
          return Center(
            child: Text(
              'Error: ${snapshot.error}',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
          );
        } else if (snapshot.hasData) {
          FavModel? fav = snapshot.data as FavModel?;
          return Scaffold(
            backgroundColor: Color(0xffE3B6B1),
            body: ListView.builder(
              itemCount: fav?.favorites.length ?? 0,
              itemBuilder: (context, index) {
                  return ItemFavWidget(context:context,Name: fav!.favorites[index].name, Details: "    ", ID: fav.favorites[index].productId,  Number: fav.favorites[index].description);
              },
            ),
          );
        } else {
          return  Center(
            child: Text(
              S.of(context).NoData,
              style: TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          );
        }
      },
    ),
    );
  }

  Future<FavModel?> showFav() async {
    final Dio _dio = Dio();
    String? token = await getTokenFromPrefs();
    print(token);
    try {
      var options = Options(headers: {'Authorization': 'Bearer $token'});
      Response response = await _dio.get(
        'http://10.0.2.2:8000/api/user/favorites',
        options: options,
      );
      print("Request successful");
      print(response.data.toString());
      if (response.statusCode == 200) {
        return FavModel.fromJson(response.data);
      }
    } catch (e) {
      print("Error: $e");
    }
    return null;
  }
  Future<String?> getTokenFromPrefs() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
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
  Future<Response?> delFromFav(
      {required int product_id}) async {
    var dio = Dio();
    String? token = await getTokenFromPrefs();
    print(token);
    try {
      var options = Options(headers: {'Authorization': 'Bearer $token'});
      String url = "http://10.0.2.2:8000/api/user/favorites?product_id=$product_id";
      var response = await dio.delete(url,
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

}
