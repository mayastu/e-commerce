import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled6/added/loginScreen.dart';
import 'package:untitled6/ui/Home.dart';
import '../Models/profileModel.dart';
import '../Models/switchLangModel.dart';
import '../added/introScreen.dart';
import '../generated/l10n.dart';
import '../main.dart';

class Profile extends StatefulWidget {

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: showProfile(),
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
            return Center(
              child: Text(
                '${S
                    .of(context)
                    .Error + snapshot.error.toString()}',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
            );
          } else if (snapshot.hasData) {
            ProfileModel? profile = snapshot.data as ProfileModel?;
            return Scaffold(
              appBar: AppBar(
                iconTheme: IconThemeData(color: Colors.white),
                actions: [
                  IconButton(
                    icon: Icon(Icons.delete, color: Colors.white, size: 30,),
                    onPressed: () {
                        GetImage();
                      },),
                ],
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
                  S
                      .of(context)
                      .Profile,
                  style: TextStyle(
                    fontFamily: 'Georgia',
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                centerTitle: true,
              ),
              backgroundColor: Color(0xFFE3B6B1),
              body: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16.0, vertical: 25),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(
                        child: Stack(
                          children: [
                            CircleAvatar(
                              radius: MediaQuery
                                  .of(context)
                                  .size
                                  .width * 0.18,
                              backgroundColor: Colors.white,
                              child: CircleAvatar(
                                radius: MediaQuery
                                    .of(context)
                                    .size
                                    .width * 0.17,
                                backgroundColor: Color(0xFFE3B6B1),
                                child:  Image(
                                  image: selectedImage ==
                                      null
                                      ? AssetImage(
                                      "assets/bus.png")
                                      : FileImage(File(
                                      selectedImage!
                                          .path))
                                  as ImageProvider<
                                      Object>, // Ensure the file image is also a square.
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 24),
                      Card(
                        color: Color(0xFFFEE3DB),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 6,
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    '${profile?.profile.firstName} ${profile!
                                        .profile.lastName}',
                                    style: TextStyle(
                                      fontFamily: 'Georgia',
                                      color: Color(0xFF150016),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 22,
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(
                                        left: isArabic() ? 0 : 135.0,
                                        right: isArabic() ? 135 : 0),
                                    child: DropdownButton<String>(
                                      value:
                                      BlocProvider
                                          .of<LanguageCubit>(context)
                                          .state
                                          .languageCode,
                                      onChanged: (String? newValue) {
                                        setState(() {
                                          SwitchLan();
                                          if (newValue != null) {
                                            BlocProvider.of<LanguageCubit>(
                                                context)
                                                .switchLanguage(newValue);
                                          }
                                        });
                                      },
                                      items: <String>['en', 'ar']
                                          .map<DropdownMenuItem<String>>(
                                              (String value) {
                                            return DropdownMenuItem<String>(
                                              value: value,
                                              child: Text(
                                                value.toUpperCase(),
                                                style: TextStyle(
                                                    color: Color(0xFF845162)),
                                              ),
                                            );
                                          }).toList(),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(color: Color(0xFF150016)),
                              SizedBox(height: 16),
                              buildInfoRow(S
                                  .of(context)
                                  .Mobile + " ",
                                  profile.profile.mobile.toString()),
                              SizedBox(height: 12),
                            buildInfoRow(S
                                      .of(context)
                                      .Email + " ",
                                      profile.profile.email.toString() ??
                                          "Not provided"),
                              SizedBox(height: 12),
                              buildInfoRow(S
                                  .of(context)
                                  .Address + " ",
                                  profile.profile.address.toString() ??
                                      "Not provided"),
                              SizedBox(height: 12),
                              buildInfoRow(S
                                  .of(context)
                                  .Location + " ",
                                  profile.profile.latitude.toString() + " , " +
                                      profile.profile.longitude.toString() ??
                                      "Not provided"
                              ),
                              SizedBox(height: 16),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 8),
                      Padding(
                        padding: EdgeInsets.only(left: isArabic() ? 4 : 220.0,
                            right: isArabic() ? 220 : 4),
                        child: ElevatedButton.icon(
                          onPressed: () {
                            logout();
                          },
                          icon: Icon(Icons.logout, color: Colors.white),
                          label: Text(
                            S
                                .of(context)
                                .logout,
                            style: TextStyle(
                              fontFamily: 'Georgia',
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF845162),
                            padding: EdgeInsets.symmetric(vertical: 10),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 5,
                          ),
                        ),
                      ),


                    ],
                  ),
                ),
              ),
            );
          } else {
            return Center(
              child: Text(
                S
                    .of(context)
                    .NoData,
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

  Future<ProfileModel?> showProfile() async {
    final Dio _dio = Dio();
    String? token = await getTokenFromPrefs();
    print(token);
    try {
      var options = Options(headers: {'Authorization': 'Bearer $token'});
      Response response = await _dio.get(
        'http://10.0.2.2:8000/api/user/profile/show',
        options: options,
      );
      print("Request successful");
      print(response.data.toString());
      if (response.statusCode == 200) {
        return ProfileModel.fromJson(response.data);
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

  Widget buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              '$label:',
              style: TextStyle(
                fontFamily: 'Georgia',
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Color(0xFF150016),
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontFamily: 'Georgia',
                fontSize: 20,
                color: Color(0xFF150016),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> logout() async {
    final Dio _dio = Dio();
    String? token = await getTokenFromPrefs();

    if (token == null) {
      print('No token found');
      return;
    }

    try {
      Response response = await _dio.get(
        'http://10.0.2.2:8000/api/user/logout',
        options: Options(
          headers: {'Authorization': 'Bearer $token'},
        ),
      );
      print("Logout successful");
      print(response.data);
      if (response.statusCode == 200) {
        if (response.data["message"] == "logged out successfully...") {
          final prefs = await SharedPreferences.getInstance();
          await prefs.remove('fcm_token');
          await prefs.remove('token');
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => IntroScreen()),
                (route) => false,
          );
        }
      }
    } on DioError catch (e) {
      print('Logout failed');
      print(e.response?.data);
    }
  }

  Future<void> delProfile() async {
    final Dio _dio = Dio();
    String? token = await getTokenFromPrefs();

    if (token == null) {
      print('No token found');
      return;
    }

    try {
      Response response = await _dio.get(
        'http://10.0.2.2:8000/api/user/profile/delete',
        options: Options(
          headers: {'Authorization': 'Bearer $token'},
        ),
      );
      print("Logout successful");
      print(response.data);
      if (response.statusCode == 200) {
        if (response.data["message"] == "logged out successfully...") {
          Navigator.push(
              context, MaterialPageRoute(builder: (context) => LogedScreen()));
        }
      }
    } on DioError catch (e) {
      print('Logout failed');
      print(e.response?.data);
    }
  }

  bool isArabic() {
    return Intl.getCurrentLocale() == 'ar';
  }

  Future<SwitchLang?> SwitchLan() async {
    final Dio _dio = Dio();
    String? token = await getTokenFromPrefs();
    var options = Options(headers: {'Authorization': 'Bearer $token'});
    try {
      Response response = await _dio.get(options: options,
        'http://10.0.2.2:8000/api/user/switch_lang',
      );
      print("Request successful");
      print(response.data.toString());
      if (response.statusCode == 200) {
        return SwitchLang.fromJson(response.data);
      }
    } catch (e) {
      print("Error: $e");
    }
    return null;
  }

  void _showQuantityDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Color(0xff845162),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: Container(
            width: MediaQuery
                .of(context)
                .size
                .width * 0.8,
            height: MediaQuery
                .of(context)
                .size
                .height * 0.24,
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Are you sure you want to delete your profile and exit ?',
                  style: TextStyle(
                    fontFamily: 'Georgia',
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 23,
                  ),
                ),
                SizedBox(height: 10,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: Text(
                        S
                            .of(context)
                            .Cancel,
                        style: TextStyle(color: Colors.white,
                            fontFamily: 'Georgia',
                            fontSize: 20,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        logout();
                      },
                      child: Text(
                        S
                            .of(context)
                            .Save,
                        style: TextStyle(color: Colors.white
                            , fontFamily: 'Georgia',
                            fontSize: 20, fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
  File? selectedImage;
  Future<void> GetImage() async {
    try {
      final pickedFile =
      await ImagePicker().pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        setState(() {
          selectedImage = File(pickedFile.path);
        });
      } else {
        print('No image selected.');
      }
    } catch (e) {
      print('Error picking image: $e');
    }
  }
}