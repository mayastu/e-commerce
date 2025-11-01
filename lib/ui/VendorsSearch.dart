import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../Models/VendorsSearchModel.dart';
import '../Widgets/vendors.dart';
import '../generated/l10n.dart';
import 'NavBar.dart';

class SearchVendor extends StatefulWidget {
  final int ID;
  const SearchVendor({super.key, required this.ID});

  @override
  State<SearchVendor> createState() => _SearchVendorsState();
}

class _SearchVendorsState extends State<SearchVendor> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffE3B6B1),
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: Icon(
              Icons.home,
              color: Colors.white,
            ),
            onPressed: () {
              setState(() {
                Navigator.push(context,
                    MaterialPageRoute(builder: (BuildContext context) {
                  return HomeScreen(
                    Index: 0,
                  );
                }));
              });
            },
          ),
        ],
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
      body: Column(
        children: [
          // Search Field (Fixed Position)
          Padding(
            padding: const EdgeInsets.all(8.0),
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
          // Search Results (Scrollable)
          Expanded(
            child: FutureBuilder(
              future: SearchVendors(
                main_category_id: widget.ID,
                search_text: _searchController.text,
              ),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(
                    child: CircularProgressIndicator(
                      color: Color(0xff845162),
                    ),
                  );
                } else if (snapshot.hasError) {
                  return Center(
                    child: Text('Error: ${snapshot.error}'),
                  );
                } else if (snapshot.hasData) {
                  SearchhVendors? ven = snapshot.data as SearchhVendors?;
                  return ListView.builder(
                    itemCount: ven?.result.length ?? 0,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding:
                            const EdgeInsets.only(top: 8.0, right: 8, left: 8),
                        child: Vendors(
                          Name: ven!.result[index].translatedName,
                          Img: '',
                          context: context,
                          ID: ven.result[index].id,
                        ),
                      );
                    },
                  );
                } else {
                  return Center(
                    child: Text(S.of(context).NoData),
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<SearchhVendors?> SearchVendors(
      {required int main_category_id, required String search_text}) async {
    var dio = Dio();
    String? token = await getTokenFromPrefs();
    print(token);
    try {
      var options = Options(headers: {'Authorization': 'Bearer $token'});
      String url =
          "http://10.0.2.2:8000/api/user/vendors/search?main_category_id=$main_category_id&search_text=$search_text";
      var response = await dio.post(url, options: options);
      if (response.statusCode == 200) {
        print(response.statusCode.toString());
        print(response.data.toString());
        SearchhVendors model = SearchhVendors.fromJson(response.data);
        return model;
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
