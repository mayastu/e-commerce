import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled6/ui/Categories.dart';
import 'package:untitled6/ui/Cart.dart';
import 'package:untitled6/ui/NavBar.dart';
import '../Models/addToCartModel.dart';
import '../Models/proDetModel.dart';
import '../Models/venDetailsModel.dart';
import '../generated/l10n.dart';

class Prodetails extends StatefulWidget {
  final int id;
  const Prodetails({super.key, required this.id});

  @override
  State<Prodetails> createState() => _ProdetailsState();
}

int counter = 0;

class _ProdetailsState extends State<Prodetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffE3B6B1),
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        elevation: 0,
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xff150016), Color(0xff845162)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: Text(
          S.of(context).Details,
          style: TextStyle(
            fontFamily: 'Georgia',
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: FutureBuilder(
          future: prductDetails(id: widget.id),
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
              return Text(S.of(context).Error+snapshot.error.toString());
            } else if (snapshot.hasData) {
              ProductDetsModel? product = snapshot.data as ProductDetsModel?;
              return SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.only(left: 16.0,right: 16,bottom: 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child:  MediaQuery.removePadding(
                          context: context,
                          removeTop: true,
                          child: Container(
                            width: 270,
                            height: 200,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.2),
                                  spreadRadius: 4,
                                  blurRadius: 10,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.all(20.0),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.1),
                              spreadRadius: 4,
                              blurRadius: 8,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _infoRow(
                              icon: Icons.store,
                              title: S.of(context).Name,
                              value: product!.products.translatedName.toString(),
                            ),
                            const Divider(),
                            _infoRow(
                              icon: Icons.money,
                              title: S.of(context).Amount,
                              value: product.products.amount.toString(),
                            ),
                            const Divider(),
                            _infoRow(
                              icon: Icons.attach_money,
                              title: S.of(context).Price,
                              value: product.products.price.toString(),
                            ),
                            const Divider(),
                            _infoRow(
                              icon: Icons.description,
                              title: S.of(context).Description,
                              value: product.products.translatedDescription.toString(),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                addToChart(
                                  product_id: product.products.id,
                                  quantity: counter,
                                );
                                counter = 0;
                              });
                            },
                            child: Container(
                              width: 232,
                              height: 55,
                              margin: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Color(0xff150016),
                                    Color(0xff845162)
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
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
                                  S.of(context).Add,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontFamily: 'Georgia',
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(left:isArabic()?0: 10.0,right: isArabic()?10:0),
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  if (counter > 0) counter--;
                                });
                              },
                              child: Container(
                                width: 50,
                                height: 55,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0xff150016),
                                      Color(0xff845162)
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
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
                                child: Icon(
                                  Icons.remove,
                                  color: Colors.white,
                                  size: 25,
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 10.0),
                            child: Text(
                              '$counter',
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.w600,
                                color: Color(0xff212D40),
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                             int amount = product.products.amount;
                              setState(() {
                                if (counter < amount) counter++;
                              });
                            },
                            child: Container(
                              width: 50,
                              height: 55,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Color(0xff150016),
                                    Color(0xff845162)
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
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
                              child: Icon(
                                Icons.add,
                                color: Colors.white,
                                size: 25,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (BuildContext context) {
                                return HomeScreen(Index: 2);
                              },
                            ),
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
                              S.of(context).View,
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
              );
            } else {
              return  Center(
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
      ),
    );
  }

  Future<String?> getTokenFromPrefs() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  Future<Response?> addToChart(
      {required int product_id, required int quantity}) async {
    var dio = Dio();
    String? token = await getTokenFromPrefs();
    print(token);
    try {
      var options = Options(headers: {'Authorization': 'Bearer $token'});
      String url = "http://10.0.2.2:8000/api/user/cart";

      var response = await dio.post(url,
          data: {
            "product_id": product_id,
            "quantity": quantity,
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

  Future<ProductDetsModel?> prductDetails({required int id}) async {
    final Dio _dio = Dio();
    String? token = await getTokenFromPrefs();
    var options = Options(headers: {'Authorization': 'Bearer $token'});
    try {
      Response response = await _dio.get( options: options,
        'http://10.0.2.2:8000/api/user/products/$id',
      );
      print("Request successful");
      print(token);
      print(response.data.toString());
      if (response.statusCode == 200) {
        print(ProductDetsModel.fromJson(response.data));
        return ProductDetsModel.fromJson(response.data);
      }
    } catch (e) {
      print("Error: $e");
    }
    return null;
  }

  Widget _infoRow({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          color: const Color(0xff845162),
          size: 24,
        ),
        const SizedBox(width: 15),
        Text(
          "$title: ",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            fontFamily: 'Georgia',
            color: Color(0xFF212D40),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              fontFamily: 'Georgia',
              color: Color(0xFF212D40),
            ),
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
          ),
        ),
      ],
    );
  }


  bool isArabic(){
    return Intl.getCurrentLocale() == 'ar';
  }
}
