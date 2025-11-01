import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../ui/proDetails.dart';

class ItemWidget extends StatefulWidget {
  final int ID;
  final String Name;
  final String Details;
  final String Number;
  final int isFav;

  const ItemWidget({
    Key? key,
    required this.ID,
    required this.Name,
    required this.Details,
    required this.Number,
    required this.isFav,
  }) : super(key: key);

  @override
  _ItemWidgetState createState() => _ItemWidgetState();
}

class _ItemWidgetState extends State<ItemWidget> {
  late int isFav;

  @override
  void initState() {
    super.initState();
    isFav = widget.isFav;
  }

  Future<void> toggleFavorite() async {
    if (isFav == 0) {
      await addToFav(product_id: widget.ID);
      setState(() {
        isFav = 1;
      });
    } else {
      await delFromFav(product_id: widget.ID);
      setState(() {
        isFav = 0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (BuildContext context) {
            return Prodetails(id: widget.ID,);
          }),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff150016), Color(0xff845162)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              spreadRadius: 1,
              blurRadius: 8,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    spreadRadius: 1,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Icon(
                Icons.image,
                color: Colors.black38,
                size: 40,
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.Name,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      fontFamily: 'Georgia',
                      letterSpacing: 0.5,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                  SizedBox(height: 8),

                  Text(
                    widget.Number,
                    style: TextStyle(
                      fontSize: 18,
                      fontFamily: 'Georgia',
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),

                  SizedBox(height: 8),
                  Text(
                    widget.Details,
                    style: TextStyle(
                      fontSize: 18,
                      fontFamily: 'Georgia',
                      color: Colors.white,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            IconButton(
              icon: Icon(
                isFav == 1 ? Icons.favorite : Icons.favorite_border,
                color: Color(0xffE3B6B1),
                size: 30,
              ),
              onPressed: toggleFavorite,
            ),
          ],
        ),
      ),
    );
  }
}

Future<String?> getTokenFromPrefs() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  return prefs.getString('token');
}

Future<Response?> addToFav({required int product_id}) async {
  var dio = Dio();
  String? token = await getTokenFromPrefs();
  print(token);
  try {
    var options = Options(headers: {'Authorization': 'Bearer $token'});
    String url = "http://10.0.2.2:8000/api/user/favorites?product_id=$product_id";
    var response = await dio.post(url, options: options);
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

Future<Response?> delFromFav({required int product_id}) async {
  var dio = Dio();
  String? token = await getTokenFromPrefs();
  print(token);
  try {
    var options = Options(headers: {'Authorization': 'Bearer $token'});
    String url = "http://10.0.2.2:8000/api/user/favorites?product_id=$product_id";
    var response = await dio.delete(url, options: options);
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
