import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled6/ui/NavBar.dart';
import 'package:untitled6/ui/profile.dart';
import '../Models/mainCatModel.dart';
import '../Widgets/buildGridItem.dart';
import '../added/introScreen.dart';
import '../generated/l10n.dart';
import 'DeliveryAppInfoWidget.dart';
import 'Notifications.dart';

class Home extends StatefulWidget {
  @override
  State<Home> createState() => _HomeState();
}

Future<String?> getTokenFromPrefs() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  return prefs.getString('token');
}

Future<MainCatModel?> getMainCat() async {
  final Dio _dio = Dio();
  String? token = await getTokenFromPrefs();
  var options = Options(headers: {'Authorization': 'Bearer $token'});
  try {
    Response response = await _dio.get(
      options: options,
      'http://10.0.2.2:8000/api/user/main_categories',
    );
    print("Request successful");
    print(response.data.toString());
    if (response.statusCode == 200) {
      return MainCatModel.fromJson(response.data);
    }
  } catch (e) {
    print("Error: $e");
  }
  return null;
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffE3B6B1),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 300,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xff150016), Color(0xff845162)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius:
                    const BorderRadius.vertical(bottom: Radius.circular(40)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: 75,
                    left: isArabic() ? 20 : 40,
                    right: isArabic() ? 60 : 20,
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            S.of(context).home1,
                            style: TextStyle(
                              color: const Color(0xffE3B6B1),
                              fontFamily: 'Georgia',
                              fontSize: isArabic() ? 33 : 30,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.5,
                              height: 1.3,
                              shadows: [
                                Shadow(
                                  blurRadius: 8,
                                  color: Colors.black.withOpacity(0.5),
                                  offset: const Offset(2, 2),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    top: 120,
                    left: 20,
                    right: isArabic() ? 5 : 20,
                    child: AnimatedOpacity(
                      opacity: 1.0,
                      duration: const Duration(seconds: 2),
                      child: Text(
                        S.of(context).home2,
                        style: TextStyle(
                          color: Colors.white,
                          fontFamily: 'Georgia',
                          fontSize: isArabic() ? 23 : 20,
                          fontWeight: FontWeight.w400,
                          letterSpacing: 1.2,
                          height: 1.4,
                          shadows: [
                            Shadow(
                              blurRadius: 8,
                              color: Colors.black.withOpacity(0.5),
                              offset: const Offset(1, 1),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 30,
                    left: 30,
                    right: 20,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Icon(
                          Icons.delivery_dining,
                          color: Color(0xffE3B6B1),
                          size: 28,
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            S.of(context).home3,
                            style: TextStyle(
                              color: const Color(0xffE3B6B1),
                              fontFamily: 'Georgia',
                              fontSize: isArabic() ? 22 : 18,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                  left: isArabic() ? 0 : 16.0,
                  top: 16.0,
                  right: isArabic() ? 20 : 0),
              child: Text(
                S.of(context).Features,
                style: TextStyle(
                  color: const Color(0xff150016),
                  fontFamily: 'Georgia',
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            MediaQuery.removePadding(
              context: context,
              removeTop: true,
              child: Padding(
                padding:
                    EdgeInsets.only(top: 10.0, left: 10, right: 10, bottom: 4),
                child: SizedBox(
                  height: 130,
                  width: 500,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    shrinkWrap: true,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (BuildContext context) {
                              return Profile();
                            }),
                          );
                        },
                        child:
                            _buildGridItem(Icons.person, S.of(context).Profile),
                      ),
                      GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (BuildContext context) {
                                return HomeScreen(Index: 4,);
                              }),
                            );
                          },
                          child: _buildGridItem(
                              Icons.inventory, S.of(context).Order)),
                      GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (BuildContext context) {
                                return Notifications();
                              }),
                            );
                          },
                          child: _buildGridItem(Icons.notifications,
                              S.of(context).Notifications)),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (BuildContext context) {
                              return DeliveryAppInfoWidget();
                            }),
                          );
                        },
                        child: _buildGridItem(Icons.info, S.of(context).Info),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                  left: 16.0, top: 4, right: isArabic() ? 20 : 0),
              child: Text(
                S.of(context).Notifications,
                style: TextStyle(
                  color: const Color(0xff150016),
                  fontFamily: 'Georgia',
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15, top: 10, right: 14),
              child: SizedBox(
                  height: 130,
                  child: MediaQuery.removePadding(
                      context: context,
                      removeTop: true,
                      child: ListView(children: [
                        Notification(),
                        Notification(),
                        Notification()
                      ]))),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGridItem(IconData icon, String label) {
    return Padding(
      padding: EdgeInsets.only(
        right: 10,
      ),
      child: Container(
        height: 130,
        width: 130,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.0),
          border: Border.all(
            color: Colors.white,
            width: 1.5,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xff845162),
              ),
              padding: const EdgeInsets.all(12.0),
              child: Icon(
                icon,
                color: Color(0xffE3B6B1),
                size: 28,
              ),
            ),
            const SizedBox(height: 8.0),
            Text(
              label,
              style: TextStyle(
                color: Color(0xff845162),
                fontFamily: 'Georgia',
                fontWeight: FontWeight.w600,
                fontSize: 16.0,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget Notification() => Padding(
        padding: const EdgeInsets.only(bottom: 12.0),
        child: Container(
          width: double.infinity,
          height: 80,
          decoration: BoxDecoration(
            color: Color(0xff845162),
            borderRadius: BorderRadius.circular(16.0),
          ),
          child: Padding(
            padding: EdgeInsets.only(
                top: 10.0, left: 20, right: isArabic() ? 20 : 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  S.of(context).Notifications_name,
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Georgia',
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  S.of(context).Body,
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Georgia',
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                )
              ],
            ),
          ),
        ),
      );
}

bool isArabic() {
  return Intl.getCurrentLocale() == 'ar';
}
