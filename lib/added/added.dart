
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../Widgets/IteminSearch.dart';
import '../generated/l10n.dart';
import '../ui/NavBar.dart';

class CodeVerificationPage extends StatefulWidget {
  final String code;
  final String number;
  const CodeVerificationPage({super.key, required this.code, required this.number});

  @override
  _CodeVerificationPageState createState() => _CodeVerificationPageState();
}`

class _CodeVerificationPageState extends State<CodeVerificationPage> {
  TextEditingController codeController = TextEditingController();
  final _formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Padding(
            padding: const EdgeInsets.only(top: 80),
            child: Form(
              key: _formkey,
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    height: 400,
                    decoration: BoxDecoration(
                      color: Color(0xffE3B6B1),
                      borderRadius: BorderRadius.all(Radius.circular(80)),
                      image: DecorationImage(
                        image: AssetImage("assets/Keamanan-Privasi.png"),
                        fit: BoxFit
                            .cover,

                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(S
                      .of(context)
                      .yourCode + widget.code,
                    style: TextStyle(color: Color(0xff845162)),
                  ),
                  SizedBox(height: 10),
                  Container(
                    child: TextFormField(
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'The code Must not be empty';
                        }
                        return null;
                      },
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      controller: codeController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        LengthLimitingTextInputFormatter(7),
                      ],
                      decoration: InputDecoration(
                        labelStyle: TextStyle(color: Color(0xff845162)),
                        prefixIcon: Icon(Icons.lock, color: Color(0xff845162)),
                        filled: true,
                        fillColor: Colors.pinkAccent.withOpacity(0.1),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide
                              .none,),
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
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      print(codeController.text);
                      print(widget.code);
                      print(widget.number);
                      verify(code: codeController.text, number: widget.number);
                    },
                    child: Text(
                      S
                          .of(context)
                          .Confirm,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xff845162),
                      minimumSize: Size(double.infinity, 60),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                            15),
                      ),
                      padding: EdgeInsets
                          .zero,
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

  late SharedPreferences prefs;

  void initSharedPref() async {
    prefs = await SharedPreferences.getInstance();
  }

  void initState() {
    super.initState();
    initSharedPref();
  }

  Future<Response?> verify(
      {required String code, required String number}) async {
    var dio = Dio();

    try {
      String url = "http://10.0.2.2:8000/api/user/verify-mobile";
      var response = await dio.post(url,
        data: {
          "mobile": number,
          "code": code,
        },
      );
      if (response.statusCode == 200) {
        print(response.statusCode.toString());
        print(response.data.toString());
        var mytoken = response.data['token'];
        print(mytoken);
        String? token = await getStoredToken();
        FcmToken(FcmToken: token);
        prefs.setString('token', mytoken);
        if (response.data['message'] == "Mobile number verified successfully") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (BuildContext context) {
              return HomeScreen(Index: 0,);
            }),
          );
        }
        return response;
      }
    } on DioError catch (dioError) {
      if (dioError.response?.statusCode == 400) {
        SnackBar snackBar =
        SnackBar(content: Text('Wrong Cod'));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    } catch (e) {
      print("Exception: $e");
      _showErrorDialog("Exception occurred: $e");
    }
    return null;
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(S
              .of(context)
              .Error),
          content: Text(message),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(S
                  .of(context)
                  .ok),
            ),
          ],
        );
      },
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
