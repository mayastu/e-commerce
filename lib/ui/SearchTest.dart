import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../Models/venDetailsModel.dart';
import '../Models/vendorsModel.dart';
import '../Widgets/vendors.dart';
import '../generated/l10n.dart';

class Search extends StatefulWidget {
  @override
  _SearchState createState() => _SearchState();
}

class _SearchState extends State<Search> {
  String searchType = "general"; // Default search type
  final String generalSearchUrl = 'http://10.0.2.2:8000/api/user/search';
  final String vendorSearchUrl = 'localhost:8000/api/user/vendors/search';
  final String productSearchUrl = 'localhost:8000/api/user/products/search';

  Future<void> search(String query) async {
    final Dio _dio = Dio();
    String url;
    switch (searchType) {
      case 'vendors':
        url = vendorSearchUrl;
        break;
      case 'products':
        url = productSearchUrl;
        break;
      case 'general':
      default:
        url = generalSearchUrl;
        break;
    }

    String? token = await getTokenFromPrefs();
    var options = Options(headers: {'Authorization': 'Bearer $token'});

    try {
      Response response = await _dio.get(
        '$url?q=$query',
        options: options,
      );

      if (response.statusCode == 200) {
        var data = response.data;
        print('Search results: $data');
        // Handle the search results, e.g., update the UI with the results
      } else {
        throw Exception('Failed to load search results');
      }
    } catch (e) {
      print("Error: $e");
    }
  }

  Future<String?> getTokenFromPrefs() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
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
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 30.0, left: 10, right: 10),
            child: Column(
              children: [
                // Search type selection
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "S.of(context).Search_by",
                      style: TextStyle(
                        fontFamily: 'Georgia',
                        color: Color(0xff150016),
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 10),
                    DropdownButton<String>(
                      value: searchType,
                      items: <String>['general', 'vendors', 'products']
                          .map<DropdownMenuItem<String>>((String value) {
                        String label;
                        switch (value) {
                        case 'general':
                        label = 'Search';
                        break;
                        case 'vendors':
                        label = 'Vendors';
                        break;
                        case 'products':
                        label = 'Products';
                        break;
                        default:
                        label = 'Search';
                        }
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(label),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        setState(() {
                          searchType = newValue!;
                        });
                      },
                    ),
                  ],
                ),
                SizedBox(height: 20),
                // Search bar
                TextField(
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
                  onSubmitted: (query) {
                    // Handle search based on searchType and query
                    search(query);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}