import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:dio/dio.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled6/added/signup.dart';
import 'package:untitled6/ui/forgetPassword.dart';
import '../Widgets/IteminSearch.dart';
import '../generated/l10n.dart';
import '../main.dart';
import '../ui/NavBar.dart';
import 'introScreen.dart';

class LogedScreen extends StatefulWidget {
  @override
  State<LogedScreen> createState() => _LogedScreenState();
}

class _LogedScreenState extends State<LogedScreen> {
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final _formkey = GlobalKey<FormState>();
  bool isPasswordVisible = false;
  bool allFieldsFilled() {
    return phoneController.text.isNotEmpty &&
        passwordController.text.isNotEmpty;
  }
  late SharedPreferences prefs;
  Future<Response?> _login() async {
    if (allFieldsFilled()) {
      var dio = Dio();
      try {
        String url = "http://10.0.2.2:8000/api/user/login";
        var response = await dio.post(
          url,
          data: {
            'mobile': phoneController.text,
            'password': passwordController.text,
          },
        );

        if (response.data['status'] == true) {
          String? token = await getStoredToken();
          FcmToken(FcmToken: token);
          var mytoken = response.data['token'];
          print(mytoken);
          prefs.setString('token', mytoken);
          print(response.statusCode.toString());
          print(response.data.toString());
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => HomeScreen(Index: 0,)),
                (route) => false,
          );
        }
        return response;
      } on DioError catch (dioError) {
         if (dioError.response?.statusCode==401){
           SnackBar snackBar =
         SnackBar(content: Text('Wrong email or password'));
         ScaffoldMessenger.of(context).showSnackBar(snackBar);}
      }
      catch (e) {
        print("Exception: $e");
        _showErrorDialog("Exception occurred: $e");
      }
      return null;
    } else {
      _showErrorDialog(S.of(context).required);
    }
  }

  void initSharedPref() async {
    prefs = await SharedPreferences.getInstance();
  }
  void initState() {
    super.initState();
    initSharedPref();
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
      appBar: AppBar(backgroundColor: Color(0xffE3B6B1)),
      backgroundColor: Color(0xffE3B6B1),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.only(top: 40,left: 20,right: 20),
          decoration: BoxDecoration(
            color: Color(0xffE3B6B1),
          ),
          child: Center(
            child: Form(
              key: _formkey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  ClipOval(
                    child: Image.asset(
                      'assets/login.png',
                      width: 210,
                      height: 195,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'The number must not be empty';
                      }
                      if (!value.startsWith('09')) {
                        return 'number not valid';
                      }
                      if (value.length != 10) {
                        return 'Number should be 10 chars';
                      }
                      return null ;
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
                      fillColor: Colors.grey[100],
                      prefixIcon: Icon(Icons.phone, color: Color(0xff845162)),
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
                      hintText: S.of(context).login1,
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
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'Password must nut be empty';
                  }
                  return null ;
                },
                autovalidateMode: AutovalidateMode.onUserInteraction,
                obscureText: !isPasswordVisible,
                controller: passwordController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.grey[100],
                  labelStyle: TextStyle(
                    color: Color(0xff845162),
                    fontSize: 18,
                  ),
                  prefixIcon: Icon(Icons.lock, color: Color(0xff845162)),
                  hintText: S.of(context).login2,
                  hintStyle: TextStyle(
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
                ),
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                ),
                cursorColor: Color(0xff845162),
              ),
                  SizedBox(height: 10),
                  GestureDetector(
                      onTap: (){   Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => forgetPass()));},
                      child:
                      Text(S.of(context).Forget_pass,style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Color(0xff845162)),)),
                  SizedBox(height: 10),
                  Container(
                    decoration: BoxDecoration(
                      color: Color(0xff845162),
                      borderRadius: BorderRadius.all(Radius.circular(15)),),
                      height: 55,width: 400,
                    child: GestureDetector(
                      child: Center(child: Text(S.of(context).Log_in,style: TextStyle(fontSize: 18, fontWeight:FontWeight.bold,color: Colors.white))),
                      onTap: _login,
                    ),
                  ),
                  SizedBox(height: 5),
              Text(S.of(context).login3,style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Color(0xff845162)),),
                      SizedBox(height: 5),
                  Container(
                    decoration: BoxDecoration(
                      color: Color(0xff845162),
                      borderRadius: BorderRadius.all(Radius.circular(15)),),
                    height: 55,width: 400,
                    child: GestureDetector(
                      child: Center(child: Text(S.of(context).sign_up,style: TextStyle(fontSize: 18, fontWeight:FontWeight.bold,color: Colors.white))),
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => SignupScreen()));
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
  bool isArabic(){
    return Intl.getCurrentLocale() == 'ar';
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


