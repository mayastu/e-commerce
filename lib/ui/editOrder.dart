import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Editorder extends StatefulWidget {
 final int product_id;
 final int order_id;
  const Editorder({super.key, required this.product_id, required this.order_id});

  @override
  State<Editorder> createState() => _EditorderState();
}

class _EditorderState extends State<Editorder> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Padding(
      padding: const EdgeInsets.only(top: 100.0),
      child: Column(children: [
        TextField(
          controller: editingCon2,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: 'Quantity',
            filled: true,
            fillColor: Colors.pinkAccent.withOpacity(0.1),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: GestureDetector(
            child: Container(
              width: 30,
              height: 50,
              color: Colors.black87,
            ),
            onTap: () {
              int? quantity =  int.tryParse(editingCon2.text);
              setState(() {
                editOrder(
                  product_id: widget.product_id ,
                  quantity: quantity, order_id: widget.order_id,
                );
              });
            },
          ),
        ),
      ],),
    ),);
  }
  Future<String?> getTokenFromPrefs() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }
  final TextEditingController editingCon2 = TextEditingController();
  Future<Response?> editOrder(
      {required int product_id, required int? quantity, required int order_id}) async {
    var dio = Dio();
    String? token = await getTokenFromPrefs();
    print(token);
    try {
      var options = Options(headers: {'Authorization': 'Bearer $token'});
      String url = "http://10.0.2.2:8000/api/user/orders/$order_id";

      var response = await dio.put(url,
          data: {
            "items":[
              {
                "product_id": product_id,
                "quantity":quantity
              }
            ]
          },
          options: options);
      print(quantity);
      print(product_id);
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


}
