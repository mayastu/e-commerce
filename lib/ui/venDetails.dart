import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled6/ui/Categories.dart';

import '../Models/venDetailsModel.dart';
import '../generated/l10n.dart';
import 'NavBar.dart';

class venDetail extends StatefulWidget {
  final int id;
  const venDetail({super.key, required this.id});

  @override
  State<venDetail> createState() => _venDetailState();
}
Future<String?> getTokenFromPrefs() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  return prefs.getString('token');
}

Future<VenDetailsModel?> venDetails({required int id}) async {
  final Dio _dio = Dio();
  String? token = await getTokenFromPrefs();
  var options = Options(headers: {'Authorization': 'Bearer $token'});
  try {
    Response response = await _dio.get( options: options,
      'http://10.0.2.2:8000/api/user/vendors/$id',
    );
    print("Request successful");
    print(response.data.toString());
    if (response.statusCode == 200) {
      print(VenDetailsModel.fromJson(response.data));
      return VenDetailsModel.fromJson(response.data);
    }
  } catch (e) {
    print("Error: $e");
  }
  return null;
}

class _venDetailState extends State<venDetail> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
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
          S.of(context).Details,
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
        future: venDetails(id: widget.id),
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
                ' ${S.of(context).Error+snapshot.error.toString()}',
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          } else if (snapshot.hasData) {
            VenDetailsModel? vendor = snapshot.data as VenDetailsModel?;
            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        child: Icon(Icons.image,color: Color(0xff845162),
                        ),
                        width: 370,
                        height: 300,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.2),
                              spreadRadius: 4,
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.all(20.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            spreadRadius: 4,
                            blurRadius: 8,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _infoRow(
                            icon: Icons.store,
                            title: S.of(context).Name+" ",
                            value: vendor!.vendor.translatedName.toString(),
                          ),
                          const Divider(),
                          _infoRow(
                            icon: Icons.location_on,
                            title:S.of(context).Address+" ",
                            value: vendor.vendor.address.toString(),
                          ),
                          const Divider(),
                          _infoRow(
                            icon: Icons.map,
                            title: S.of(context).Location+" ",
                            value:
                            "${vendor.vendor.latitude}, ${vendor.vendor.longitude}",
                          ),
                          const Divider(),
                          _infoRow(
                            icon: Icons.email,
                            title: S.of(context).Email+" ",
                            value: vendor.vendor.email.toString(),
                          ),
                          const Divider(),
                          _infoRow(
                            icon: Icons.phone,
                            title: S.of(context).Mobile+" ",
                            value: vendor.vendor.mobile.toString(),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Center(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (BuildContext context) {
                                return Categories(ID: vendor.vendor.id);
                              },
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xff845162),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 30, vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 5,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              S.of(context).View_Pro,
                              style: TextStyle(
                                fontSize: 18,
                                fontFamily: 'Georgia',

                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(width: 10),
                            Icon(
                              Icons.arrow_forward,
                              color: Colors.white,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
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
    );
  }

  Widget _infoRow({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          color: const Color(0xff845162),
          size: 24,
        ),
        const SizedBox(width: 15),
        Text(
          "$title: ",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            fontFamily: 'Georgia',
            color: Color(0xFF212D40),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              fontFamily: 'Georgia',
              color: Color(0xFF212D40),
            ),
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
          ),
        ),
      ],
    );
  }
}