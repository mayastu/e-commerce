
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Models/SearchModel.dart';
import '../Widgets/IteminSearch.dart';
import '../Widgets/items.dart';
import '../Widgets/vendors.dart';
import '../generated/l10n.dart';
import '../main.dart';

class Search extends StatefulWidget {

  @override
  _SearchState createState() => _SearchState();
}

class _SearchState extends State<Search> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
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
          S.of(context).Search,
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
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 10.0, left: 10, right: 10),
              child: TextField(
                controller: _searchController,
                keyboardType: TextInputType.text,
                onChanged: (value) {
                  setState(() {});
                },
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.grey[100],
                  prefixIcon: Icon(Icons.search, color: Color(0xff845162)),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(
                      color: Colors.grey[300]!,
                      width: 1.5,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(
                      color: Color(0xff845162),
                      width: 2.0,
                    ),
                  ),
                  hintText: S.of(context).Search_for_items,
                  hintStyle: TextStyle(
                    fontFamily: 'Georgia',
                    fontWeight: FontWeight.bold,
                    color: Color(0xff845162),
                    fontSize: 18,
                  ),
                ),
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                ),
                cursorColor: Color(0xff845162),
              ),
            ),
            Padding(
              padding:  EdgeInsets.only(top: 8.0,right: isArabic()?0: 300, left: isArabic()?300:0),
              child: Text(S.of(context).Brands+" :",style: TextStyle(
                fontFamily: 'Georgia',
                fontWeight: FontWeight.bold,
                color: Color(0xff845162),
                fontSize: 18,
              ),),
            ),
            SizedBox(
              height: 250,
              child: FutureBuilder(
                future: Search(Value: _searchController.text),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: Color(0xff845162),
                      ),
                    );
                  } else if (snapshot.hasError) {
                    return Center(
                      child: Text(
                        '${S.of(context).Error}: ${snapshot.error}',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                      ),
                    );
                  } else if (snapshot.hasData) {
                    SearchModel? model = snapshot.data as SearchModel?;
                    if (model?.result.vendors.isEmpty ?? true) {
                      return Center(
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
                    return ListView.builder(
                      itemCount: model?.result.vendors.length,
                      itemBuilder: (context, index) {
                        // Replace this container with actual content
                        return Vendors(Name: model!.result.vendors[index].translatedName, Img: '', context: context, ID: model.result.vendors[index].mainCategoryId,);
                      },
                    );
                  } else {
                    return Center(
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
            ),
            Padding(
              padding:  EdgeInsets.only(top: 8.0,right: isArabic()?0: 300, left: isArabic()?300:0),
              child: Text(S.of(context).Items,style: TextStyle(
                fontFamily: 'Georgia',
                fontWeight: FontWeight.bold,
                color: Color(0xff845162),
                fontSize: 18,
              ),),
            ),
            SizedBox(
              height: 200,
              child: FutureBuilder(
                future: Search(Value: _searchController.text),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: Color(0xff845162),
                      ),
                    );
                  } else if (snapshot.hasError) {
                    return Center(
                      child: Text(
                        '${S.of(context).Error}: ${snapshot.error}',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                      ),
                    );
                  } else if (snapshot.hasData) {
                    SearchModel? model = snapshot.data as SearchModel?;
                    if (model?.result.products.isEmpty ?? true) {
                      return Center(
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
                    return ListView.builder(
                      itemCount: model?.result.products.length,
                      itemBuilder: (context, index) {
                        // Replace this container with actual content
                        return Itemss(Name: model!.result.products[index].translatedName, ID: model.result.products[index].productCategoryId,Details: '', Number: '',);
                      },
                    );
                  } else {
                    return Center(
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
            ),
          ],
        ),
      ),
    );
  }
  Future<SearchModel?> Search({required String Value}) async {
    var dio = Dio();
    String? token = await getTokenFromPrefs();
    print(token);
    try {
      var options = Options(headers: {'Authorization': 'Bearer $token'});
      try {
      } catch (e, s) {
        print(s);
      }
      String url = "http://10.0.2.2:8000/api/user/search?search_text=$Value";
      var response = await dio.post(url, options: options);
      if (response.statusCode == 200) {
        print(response.statusCode.toString());
        print(response.data.toString());
        return SearchModel.fromJson(response.data);
      } else {
        print("An unexpected error occurred: ${response.statusCode}");
        print("Response data: ${response.data}");
        return null;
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

}
