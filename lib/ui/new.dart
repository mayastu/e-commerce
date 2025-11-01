import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Models/mainCatModel.dart';
import '../Widgets/mainCat.dart';
import '../added/introScreen.dart';
import '../generated/l10n.dart';
import 'Home.dart';

class Page5 extends StatefulWidget {
  const Page5({super.key});

  @override
  State<Page5> createState() => _Page5State();
}

class _Page5State extends State<Page5> {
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
          S.of(context).Main_Cat,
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
        padding: const EdgeInsets.all(16.0),
        child: FutureBuilder(
          future: getMainCat(),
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
                  ' ${S.of(context).Error+snapshot.error.toString()}',
                  style: TextStyle(color: Colors.red, fontSize: 16),
                ),
              );
            } else if (snapshot.hasData) {
              MainCatModel? mainCate = snapshot.data as MainCatModel?;
              if (mainCate == null || mainCate.mainCategories.isEmpty) {
                return Center(
                  child: Text(
                    S.of(context).NoData,
                    style: TextStyle(color: Colors.black, fontSize: 16),
                  ),
                );
              }
              return GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 2,
                  mainAxisSpacing: 2,
                  childAspectRatio: 0.95,
                ),
                itemCount: mainCate.mainCategories.length,
                itemBuilder: (context, index) {
                  return mainCat(
                    context: context,
                    Name: mainCate.mainCategories[index].translatedName,
                    Img: "",
                    ID: mainCate.mainCategories[index].id,
                  );
                },
              );
            } else {
              return Center(
                child: Text(
                  S.of(context).NoData,
                  style: TextStyle(color: Colors.black, fontSize: 16),
                ),
              );
            }
          },
        ),
      ),
    );
  }

  bool isArabic() {
    return Intl.getCurrentLocale() == 'ar';
  }
}