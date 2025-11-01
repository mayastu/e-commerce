import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled6/Widgets/itemInCard.dart';
import '../Models/showCartModel.dart';
import '../generated/l10n.dart';
import 'ordersShowing.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  Future<String?> getTokenFromPrefs() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  final TextEditingController editingCon = TextEditingController();
  final TextEditingController editingCon2 = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffE3B6B1),
      appBar: AppBar(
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
          S.of(context).my_order,
          style: TextStyle(
            fontFamily: 'Georgia',
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 20.0, left: 10, right: 10),
        child: Stack(
          children: [
            Column(
              children: [
        Expanded(
        child: FutureBuilder(
          future: showCart(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                child: CircularProgressIndicator(
                  color: Color(0xff845162),
                ),
              );
            } else if (snapshot.hasError) {
              return Center(
                child: Text('${S.of(context).Error + snapshot.error.toString()}'),
              );
            } else if (snapshot.hasData) {
              final ShowCartModel? showItems = snapshot.data as ShowCartModel?;
              if (showItems == null || showItems.cart.items.isEmpty) {
                return Center(
                  child: Text(S.of(context).NoData),
                );
              }
              return Padding(
                padding: const EdgeInsets.only(bottom: 250.0),
                child: ListView.builder(
                  physics: BouncingScrollPhysics(),
                  itemCount: showItems.cart.items.length,
                  itemBuilder: (context, index) {
                    final item = showItems.cart.items[index];
                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: index == showItems.cart.items.length - 1 ? 0.0 : 8.0, ),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12.0),
                          gradient: LinearGradient(
                            colors: [
                              Color(0xff150016),
                              Color(0xff845162),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    print(item.product.translatedName.toString());
                                  },
                                  child: itemInCard(
                                    context: context,
                                    id: item.productId,
                                    Name: item.product.translatedName.toString(),
                                    Details: item.product.translatedDescription.toString(),
                                    Number: item.product.price.toString(),
                                    Amount: item.quantity,
                                  ),
                                ),
                              ),
                              Column(
                                children: [
                                  IconButton(
                                    icon: Icon(Icons.delete, color: Colors.white),
                                    onPressed: () {
                                      setState(() {
                                        delFromChart(product_id: item.productId);
                                      });
                                    },
                                    iconSize: 35,
                                    splashColor: Colors.red,
                                    padding: EdgeInsets.zero,
                                    constraints: BoxConstraints(),
                                    color: Colors.redAccent,
                                    hoverColor: Colors.red[700],
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: IconButton(
                                      icon: Icon(Icons.edit, color: Colors.white),
                                      onPressed: () {
                                        _showQuantityDialog(context, item.productId);
                                      },
                                      iconSize: 35,
                                      padding: EdgeInsets.zero,
                                      constraints: BoxConstraints(),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              );
            } else {
              return Center(
                child: Text(S.of(context).NoData),
              );
            }
          },
        ),

        ),
              ],
            ),
            Positioned(
              bottom: 115,
              left: 8,
              right: 8,
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        createOrder();
                      });
                    },
                    child: Container(
                      width: double.infinity,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Color(0xfff1f1f1),
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.3),
                            spreadRadius: 2,
                            blurRadius: 5,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          S.of(context).create_order,
                          style: TextStyle(
                            color: Color(0xff212D40),
                            fontSize: 18,
                            fontFamily: 'Georgia',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 8),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (BuildContext context) {
                          return ordersShowing();
                        }),
                      );
                    },
                    child: Container(
                      width: double.infinity,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Color(0xfff1f1f1),
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.3),
                            spreadRadius: 2,
                            blurRadius: 5,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          S.of(context).ShowOrder,
                          style: TextStyle(
                            color: Color(0xff212D40),
                            fontSize: 18,
                            fontFamily: 'Georgia',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      )

    );
  }

  Future<Response?> delFromChart({required int product_id}) async {
    var dio = Dio();
    String? token = await getTokenFromPrefs();
    print(token);
    try {
      var options = Options(headers: {'Authorization': 'Bearer $token'});
      String url = "http://10.0.2.2:8000/api/user/cart";

      var response = await dio.delete(url,
          data: {
            "product_id": product_id,
          },
          options: options);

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

  Future<Response?> editChart(
      {required int product_id, required int quantity}) async {
    var dio = Dio();
    String? token = await getTokenFromPrefs();
    print(token);
    try {
      var options = Options(headers: {'Authorization': 'Bearer $token'});
      String url = "http://10.0.2.2:8000/api/user/cart";

      var response = await dio.put(url,
          data: {"product_id": product_id, "quantity": quantity},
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

  Future<ShowCartModel?> showCart() async {
    final Dio _dio = Dio();
    String? token = await getTokenFromPrefs();
    print(token);
    try {
      var options = Options(headers: {'Authorization': 'Bearer $token'});
      Response response = await _dio.get(
        'http://10.0.2.2:8000/api/user/cart',
        options: options,
      );
      print("Request successful");
      print(response.data.toString());
      if (response.statusCode == 200) {
        return ShowCartModel.fromJson(response.data);
      }
    } catch (e) {
      print("Error: $e");
    }
    return null;
  }

  Future<Response?> createOrder() async {
    var dio = Dio();
    String? token = await getTokenFromPrefs();
    print(token);
    try {
      var options = Options(headers: {'Authorization': 'Bearer $token'});
      String url = "http://10.0.2.2:8000/api/user/orders";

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

  void _showQuantityDialog(BuildContext context, int productId) {
    TextEditingController quantityController = TextEditingController();
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Color(0xff845162),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: Container(
            width: MediaQuery.of(context).size.width * 0.8,
            height: MediaQuery.of(context).size.height * 0.25,
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Edit Quantity',
                  style: TextStyle(
                    fontFamily: 'Georgia',
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 23,
                  ),
                ),
                SizedBox(height: 16),
                TextField(
                  controller: quantityController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    labelStyle: TextStyle(color: Colors.white),
                    hintText: 'Enter quantity',
                    hintStyle: TextStyle(color: Color(0xff150016),fontFamily: 'Georgia',
                        fontSize: 18,fontWeight: FontWeight.bold
                    ),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white),
                    ),
                  ),
                  style: TextStyle(color: Colors.black),
                ),
                Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: Text(
                        'Cancel',
                        style: TextStyle(color: Colors.white,fontFamily: 'Georgia',fontSize: 20,fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        final int quantity = int.tryParse(quantityController.text) ?? 1;
                        setState(() {
                          editChart(product_id: productId, quantity: quantity);
                        });
                        Navigator.of(context).pop();
                      },
                      child: Text(
                        'Save',
                        style: TextStyle(color: Colors.white
                        ,                  fontFamily: 'Georgia',
                            fontSize: 20,fontWeight: FontWeight.bold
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
}
