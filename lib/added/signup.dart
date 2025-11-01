
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled6/main.dart';

import '../Widgets/IteminSearch.dart';
import '../generated/l10n.dart';
import 'added.dart';

class SignupScreen extends StatefulWidget {
  @override
  _SignupScreenState createState() => _SignupScreenState();
}


class _SignupScreenState extends State<SignupScreen> {
  final _formkey = GlobalKey<FormState>();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController longitudeController = TextEditingController();
  final TextEditingController latitudeController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  String? selectedCity;
  List<String> cities = [];


 bool isPasswordVisible = false;
  bool isConfierdPasswordVisible = false;
  bool allFieldsFilled() {
    return firstNameController.text.isNotEmpty &&
        lastNameController.text.isNotEmpty &&
        phoneController.text.isNotEmpty&&
        passwordController.text.isNotEmpty&&
        confirmPasswordController.text.isNotEmpty
    ;

  }
  final Dio dio = Dio();

  Future <Response?>  registerUser() async {
    if (allFieldsFilled()) {
      var Code;
      try {
        var formData = {
          'firstName': firstNameController.text,
          'lastName': lastNameController.text,
          'mobile': phoneController.text,
          'password': passwordController.text,
          'password_confirmation':confirmPasswordController.text,
          'address':selectedCity,
          'latitude':latitudeController.text,
          'longitude':longitudeController.text,
          'email':emailController.text
        };

        Response response = await dio.post(
          'http://10.0.2.2:8000/api/user/register',
          data: formData,
        );
        print(response.statusCode);
        if (response.statusCode == 200 || response.statusCode == 201) {
          if(response.data['message'] == 'the user created successfully but the number must be confirmed in order to become authenticated'){
            Code = response.data['code'];
            print(Code);
          }
          print(response.data);
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => CodeVerificationPage(code:Code, number: phoneController.text,)),
          );
        }}
        on DioError catch (dioError) {
        if (dioError.response?.statusCode==422){
          SnackBar snackBar =
          SnackBar(content: Text('Number already used'));
          ScaffoldMessenger.of(context).showSnackBar(snackBar);}
      }catch (e) {
        print("Exception: $e");
        _showErrorDialog("Exception occurred: $e");
      }
      return null;
    } else {
      _showErrorDialog(S.of(context).required);
    }
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(S.of(context).Error),
          content: Text(message),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(S.of(context).ok),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffE3B6B1),
      appBar: AppBar(
        backgroundColor: Color(0xffE3B6B1),
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Color(0xffE3B6B1),
          ),
          child: Form(
            key: _formkey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Row(children: [
                  Container(
                    width:175,
                    child: TextFormField(
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'First name mustn\'t be empty';
                        }
                        return null ;
                      },
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                    controller: firstNameController,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      prefixIcon: Icon(Icons.person, color: Color(0xff845162)),
                      labelStyle: TextStyle(
                        color: Color(0xff845162),
                        fontSize: 18,
                      ),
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
                      hintText: S.of(context).sign_up1,
                      hintStyle: TextStyle(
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
                  SizedBox(width: 15),
                  Container(width: 175,
                    child: TextFormField(
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Last name mustn\'t be empty';
                        }
                        return null ;
                      },
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      controller: lastNameController,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        prefixIcon: Icon(Icons.person, color: Color(0xff845162)),
                        labelStyle: TextStyle(
                          color: Color(0xff845162),
                          fontSize: 18,
                        ),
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
                        hintText: S.of(context).sign_up2,
                        hintStyle: TextStyle(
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
                  ),],),
                SizedBox(height: 15),
                TextFormField(
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'The number cannot be empty';
                    }
                    if (int.tryParse(value) == null) {
                      return 'Please enter a valid number';
                    }
                    if (value.length != 10) {
                      return 'Number should be 10 chars';
                    }
                    if (!value.startsWith('09')) {
                      return 'number not valid';
                    }
                    return null;
                  },
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(10),
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    labelStyle: TextStyle(
                      color: Color(0xff845162),
                      fontSize: 18,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(
                        color: Colors.white,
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
                    hintText: S.of(context).sign_up3,
                    prefixIcon: Icon(Icons.phone, color: Color(0xff845162)),
                    hintStyle: TextStyle(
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
                SizedBox(height: 15),
                TextFormField(
                  controller: emailController,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Email mustn\'t be empty';
                    }
                    if (!value.contains('@gmail.com')) {
                      return 'Email not valid';
                    }
                    return null;
                  },
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey[100],
                    labelStyle: TextStyle(
                      color: Color(0xff845162),
                      fontSize: 18,
                    ),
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
                    hintText: S.of(context).emailEnter,
                    prefixIcon: Icon(Icons.email, color: Color(0xff845162)),
                    hintStyle: TextStyle(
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
                SizedBox(height: 15),
                TextFormField(
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Password mustn\'t be empty';
                    }
                    final regex = RegExp(r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[@$!%*?&]).+$');
                    if (!regex.hasMatch(value)) {
                      return 'Password must contain at least one letter, one number, and one special character (@ \$ ! % * ? &)';
                    }
                    if(value.length<8){return 'The password must be at least 8 characters.';}
                    return null;
                  },
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  obscureText: !isPasswordVisible,
                  controller: passwordController,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    prefixIcon: Icon(Icons.lock, color: Color(0xff845162)),
                    labelStyle: TextStyle(
                      color: Color(0xff845162),
                      fontSize: 18,
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                        color: Color(0xff845162),
                      ),
                      onPressed: () {
                        setState(() {
                          isPasswordVisible = !isPasswordVisible;
                        });
                      },
                    ),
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
                    hintText: S.of(context).login2,
                    hintStyle: TextStyle(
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
                SizedBox(height: 10),
                TextFormField(
                  obscureText: !isConfierdPasswordVisible,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Confirm password field mustn\'t be empty';
                    }
                    if (confirmPasswordController.text != passwordController.text)
                      {return 'passwords aren\'t the same'; }
                    return null ;
                  },
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  controller: confirmPasswordController,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey[100],
                    labelStyle: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                    ),
                    prefixIcon: Icon(Icons.lock, color: Color(0xff845162)),
                    suffixIcon: IconButton(
                      icon: Icon(
                        isConfierdPasswordVisible ? Icons.visibility : Icons.visibility_off,
                        color: Color(0xff845162),
                      ),
                      onPressed: () {
                        setState(() {
                          isConfierdPasswordVisible = !isConfierdPasswordVisible;
                        });
                      },
                    ),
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
                    hintText: S.of(context).sign_up4,
                    hintStyle: TextStyle(
                      color: Color(0xff845162),
                      fontSize: 18,
                    ),
                  ),
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xff845162),
                  ),
                  cursorColor: Color(0xff845162),
                ),
                SizedBox(height: 10),
                Row(children: [
                  Container(
                    width:178,
                    child: TextFormField(
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'longitude mustn\'t be empty';
                        }
                        return null ;
                      },
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      controller: longitudeController,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        prefixIcon: Icon(Icons.location_on_rounded, color: Color(0xff845162)),
                        labelStyle: TextStyle(
                          color: Color(0xff845162),
                          fontSize: 18,
                        ),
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
                        hintText: S.of(context).latitude,
                        hintStyle: TextStyle(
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
                  SizedBox(width: 15),
                  Container(width: 178,
                    child: TextFormField(
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'latitude mustn\'t be empty';
                        }
                        return null ;
                      },
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      controller: latitudeController,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        prefixIcon: Icon(Icons.location_on_rounded, color: Color(0xff845162)),
                        labelStyle: TextStyle(
                          color: Color(0xff845162),
                          fontSize: 18,
                        ),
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
                        hintText: S.of(context).longitude,
                        hintStyle: TextStyle(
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
                  ),],),

                SizedBox(height: 15),
                ElevatedButton(
                  onPressed: () {
                    if (allFieldsFilled()) {
                      registerUser();
                      } else {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: Text(S.of(context).Error,style: TextStyle(color: Color(0xff845162),fontWeight: FontWeight.bold),),
                            content: Text(S.of(context).required,style: TextStyle(color: Color(0xff845162),fontWeight: FontWeight.bold)),
                            actions: <Widget>[
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: Text(S.of(context).ok,style: TextStyle(color: Color(0xff845162),fontWeight: FontWeight.bold)),
                              ),
                            ],
                          );
                        },
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xff845162),
                    minimumSize: Size(400, 55),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    padding: EdgeInsets.zero,
                  ),
                  child: Center(
                    child: Text(
                      S.of(context).sign_up,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 60),
              ],
            ),
          ),
        ),
      ),
    );
  }
  Future<Response?> FcmToken({required String? FcmToken}) async {
    var dio = Dio();
    String? token = await getTokenFromPrefs();
    print(token);
    try {
      var options = Options(headers: {'Authorization': 'Bearer $token'});
      String url = "http://10.0.2.2:8000/api/user/fcm_tokens?fcm_token=$FcmToken";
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
  Future<String?> getStoredToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('fcm_token');
    print("mnmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmm"+token!);
    return prefs.getString('fcm_token');
  }

}