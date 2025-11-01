import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../Models/showOrdeModel.dart';
import '../generated/l10n.dart';

class ordersShowing extends StatefulWidget {
  const ordersShowing({super.key});

  @override
  State<ordersShowing> createState() => _ordersShowingState();
}

class _ordersShowingState extends State<ordersShowing> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffE3B6B1),
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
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
      body: FutureBuilder(
        future: showOrders(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return  Scaffold(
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
                S.of(context).Error+snapshot.error.toString(),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
            );
          } else if (snapshot.hasData) {
            ShowOrderModel? product = snapshot.data as ShowOrderModel?;
            return ListView.builder(
              itemCount: product?.orders.length,
              itemBuilder: (context, index) {
                final order = product!.orders![index];
                return Card(
                  color: Colors.white,
                  margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              S.of(context).Order+" "+order.id.toString()+' :',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Georgia',
                                color: Color(0xff150016),
                              ),
                            ),
                            Row(
                              children: [
                                IconButton(
                                  icon: Icon(Icons.delete, color: Color(0xff845162),size: 25,),
                                  onPressed: () {
                                    delOrder(order_id: order.id).then((_) {
                                      setState(() {
                                        showOrders();
                                      });
                                    });
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 8),
                        Text(
                          S.of(context).Price+" "+order.totalPrice.toString()+' :',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xff150016),
                            fontFamily: 'Georgia',
                            fontSize: 15
                          ),
                        ),
                        Text(
                           S.of(context).CreatedAt+" "+order.createdAt.toString(),
                          style: TextStyle(                            fontSize: 15
                            ,color: Colors.grey,            fontFamily: 'Georgia',
                          ),
                        ),
                        SizedBox(height: 12),
                        Text(
                          S.of(context).Items ,
                          style: TextStyle(
                            fontSize: 18,
                            fontFamily: 'Georgia',
                            fontWeight: FontWeight.bold,
                            color: Color(0xff150016),
                          ),
                        ),
                        SizedBox(height: isArabic()?0:8),
                        ...order.items!.map((item) {
                          return ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              item.product?.translatedName ?? 'Unnamed Product',
                              style: TextStyle(
                                fontSize: 18,
                                color: Color(0xff150016),
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Georgia',
                              ),
                            ),
                            subtitle: Row(
                              children: [
                                Text(
                                  S.of(context).Quantity+" : "+item.quantity.toString()+" , "+S.of(context).Price+" : "+"\$"+item.price.toString(),
                                  style: TextStyle( fontSize:15,color: Color(0xff845162),fontFamily: 'Georgia',fontWeight: FontWeight.bold
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left: 55.0),
                                  child: IconButton(
                                    icon: Icon(Icons.edit, color: Color(0xff845162),size: 25,),
                                    onPressed: () {
                                      _showQuantityDialog(context: context, order_id: order.id,pro_id: item.productId);
                                    },
                                  ),
                                ),
                              ],
                            ),
                            leading: Padding(
                              padding: EdgeInsets.only(left:isArabic()?0: 8.0,right: isArabic()?8:0),
                              child: Icon(Icons.image , color: Color(0xff845162)),
                            )
                          );
                        }).toList(),
                      ],
                    ),
                  ),
                );
              },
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
  Future<ShowOrderModel?> showOrders() async {
    final Dio _dio = Dio();
    String? token = await getTokenFromPrefs();
    print(token);
    try {
      var options = Options(headers: {'Authorization': 'Bearer $token'});
      Response response = await _dio.get(
        'http://10.0.2.2:8000/api/user/orders',
        options: options,
      );
      print("Request successful");
      print(response.data.toString());
      if (response.statusCode == 200) {
        return ShowOrderModel.fromJson(response.data);
      }
    } catch (e) {
      print("Error: $e");
    }
    return null;
  }

  bool isArabic() {
    return Intl.getCurrentLocale() == 'ar';
  }

  Future<String?> getTokenFromPrefs() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  Future<Response?> delOrder(
      {required int order_id}) async {
    var dio = Dio();
    String? token = await getTokenFromPrefs();
    print(token);
    try {
      var options = Options(headers: {'Authorization': 'Bearer $token'});
      String url = "http://10.0.2.2:8000/api/user/orders/$order_id";


      var response = await dio.delete(url,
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

  Future<Response?> editOrder(
      {required int product_id,
        required int quantity,
        required int order_id}) async {
    var dio = Dio();
    String? token = await getTokenFromPrefs();
    print(token);
    try {
      var options = Options(headers: {'Authorization': 'Bearer $token'});
      String url = "http://10.0.2.2:8000/api/user/orders/$order_id";

      var response = await dio.put(url,
          data: {
            "items": [
              {"product_id": product_id, "quantity": quantity}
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

  void _showQuantityDialog({ required BuildContext context, required order_id, required pro_id}) {
    TextEditingController quantityController = TextEditingController();
    TextEditingController IdController = TextEditingController();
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
                  S.of(context).Edit_Quantity,
                  style: TextStyle(
                    fontFamily: 'Georgia',
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 23,
                  ),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: quantityController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    labelStyle: TextStyle(color: Colors.white),
                    hintText: S.of(context).Enter_Quantity,
                    hintStyle: TextStyle(color: Color(0xff150016),fontFamily: 'Georgia',
                        fontSize: 18,fontWeight: FontWeight.bold
                    ),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white),
                    ),
                  ),
                  style: TextStyle(color: Colors.black87),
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
                        S.of(context).Cancel,
                        style: TextStyle(color: Colors.white,fontFamily: 'Georgia',fontSize: 20,fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        final int Id = int.tryParse(IdController.text) ?? 1;
                        final int quantity = int.tryParse(quantityController.text) ?? 0;
                        setState(() {
                          print(pro_id);
                          editOrder(order_id: order_id, quantity: quantity, product_id: pro_id);
                        });
                        Navigator.of(context).pop();
                      },
                      child: Text(
                        S.of(context).Save,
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
