import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled6/main.dart';

import '../added/loginScreen.dart';

class resetPass extends StatefulWidget {
  final String code;
  final String mobile;
  const resetPass({super.key, required this.code,required this.mobile});

  @override
  State<resetPass> createState() => _resetPassState();
}
final TextEditingController confirmPassCon = TextEditingController();
final TextEditingController passCon = TextEditingController();
bool isConfierdPasswordVisible = false;
bool isPasswordVisible = false;
final _formkey = GlobalKey<FormState>();

class _resetPassState extends State<resetPass> {
  @override
  Widget build(BuildContext context) {
    return   Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formkey,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 80.0),
                  child: Container(
                    width: double.infinity,
                    height: 320,
                    decoration: BoxDecoration(
                      color: Color(0xffE3B6B1),
                      borderRadius: BorderRadius.all(Radius.circular(80)),
                      image: DecorationImage(
                        image: AssetImage("assets/OIP (4).jpg"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 30),
                TextFormField(
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Password mustn\'t be empty';
                    }
                    final regex = RegExp(r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[@$!%*?&]).+$');
                    if (!regex.hasMatch(value)) {
                      return 'Password must contain at least one letter, one number, and one special character (@ \$ ! % * ? &)';
                    }
                    return null;
                  },
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  controller: passCon,
                  obscureText: !isConfierdPasswordVisible,
                  decoration: InputDecoration(
                    hintText: "New Password",
                    suffixIcon: IconButton(
                      icon: Icon(
                        isConfierdPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                        color: Color(0xff845162),
                      ),
                      onPressed: () {
                        setState(() {
                          isConfierdPasswordVisible =
                          !isConfierdPasswordVisible;
                        });
                      },
                    ),
                    hintStyle: TextStyle(color: Color(0xff845162)),
                    prefixIcon: Icon(Icons.lock, color: Color(0xff845162)),
                    filled: true,
                    fillColor: Colors.pinkAccent.withOpacity(0.1),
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
                  ),
                ),
                SizedBox(height: 20),
                TextFormField(
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Confirm password field mustn\'t be empty';
                    }
                    if (confirmPassCon.text != passCon.text)
                    {return 'passwords aren\'t the same'; }
                    return null ;
                  },
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  controller: confirmPassCon,
                  obscureText: !isConfierdPasswordVisible,
                  decoration: InputDecoration(
                    hintText: "Confirm New Password",
                    suffixIcon: IconButton(
                      icon: Icon(
                        isConfierdPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                        color: Color(0xff845162),
                      ),
                      onPressed: () {
                        setState(() {
                          isConfierdPasswordVisible =
                          !isConfierdPasswordVisible;
                        });
                      },
                    ),
                    hintStyle: TextStyle(color: Color(0xff845162)),
                    prefixIcon: Icon(Icons.lock, color: Color(0xff845162)),
                    filled: true,
                    fillColor: Colors.pinkAccent.withOpacity(0.1),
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
                  ),
                ),
                SizedBox(height: 30),
                GestureDetector(
                  onTap: () {
                    resetpass();
                  },
                  child: Container(
                    width: double.infinity,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Color(0xff845162),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Center(
                      child: Text(
                        "Reset Password",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<Response?> resetpass() async {
    var dio = Dio();
    try {
      String url = "http://10.0.2.2:8000/api/user/password/reset-password";
      var response = await dio.post(url,
        data: {
          'mobile': widget.mobile,
          'code': widget.code,
          'newPassword_confirmation':passCon.text,
          'newPassword':passCon.text
        },);

      if (response.statusCode == 200) {
        print(response.statusCode.toString());
        print(response.data.toString());
        Navigator.push(
          context,
          MaterialPageRoute(builder: (BuildContext context) {
            return LogedScreen();
          }),
        );      } else {
        print("An unexpected error occurred: ${response.statusCode}");
        print("Response data: ${response.data}");
      }
    } catch (e) {
      print("Exception occurred: $e");
    }

    return null;
  }}


