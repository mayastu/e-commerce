import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:untitled6/ui/resetPass.dart';

class forgetPass extends StatefulWidget {
  const forgetPass({super.key});

  @override
  State<forgetPass> createState() => _forgetPassState();
}
final _formkey = GlobalKey<FormState>();
final TextEditingController mobliePhoneCon = TextEditingController();
class _forgetPassState extends State<forgetPass> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 20.0,right: 20,top: 100),
          child: Form(
            key: _formkey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  height: 400,
                  decoration: BoxDecoration(
                    color: Color(0xffE3B6B1),
                    borderRadius: BorderRadius.all(Radius.circular(80)),
                    image: DecorationImage(
                      image: AssetImage("assets/OIP (1).jpg"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                SizedBox(height: 10),
                TextFormField(
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'The number cannot be empty';
                    }
                    if (int.tryParse(value) == null) {
                      return 'Please enter a valid number';
                    }
                    if (int.parse(value) < 10) {
                      return 'The number must be at least 10';
                    }
                    return null;
                  },
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  controller: mobliePhoneCon,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    hintText: "Write your mobile phone",
                    hintStyle: TextStyle(color: Color(0xff845162)),
                    prefixIcon: Icon(Icons.phone, color: Color(0xff845162)),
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
                GestureDetector(
                  onTap: () {
                    forgetpass();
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
                        "Send Reset Code",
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
  Future<Response?> forgetpass() async {
      var dio = Dio();
      try {
        String url = "http://10.0.2.2:8000/api/user/password/send-reset-code";
        var response = await dio.post(url,
          data: {
            'mobile': mobliePhoneCon.text,
          },);

        if (response.statusCode == 200) {
          print(response.statusCode.toString());
          print(response.data.toString());
          Navigator.push(
            context,
            MaterialPageRoute(builder: (BuildContext context) {
              return resetPass(code:response.data['code'],mobile:mobliePhoneCon.text);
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


