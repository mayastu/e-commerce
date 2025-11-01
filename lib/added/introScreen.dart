import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../generated/l10n.dart';
import 'loginScreen.dart';

class IntroScreen extends StatefulWidget {
  @override
  _IntroScreenState createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffE3B6B1),
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: _pageController,
              onPageChanged: (int page) {
                setState(() {
                  _currentPage = page;
                });
              },
              children: [
                buildIntroPage(
                  image: "assets/onbording1.png",
                  title: S.of(context).get_started1,
                  subtitle: S.of(context).get_started2
                ),
                buildIntroPage(
                  image: "assets/bus.png",
                  title: S.of(context).get_started3,
                  subtitle: S.of(context).get_started4,
                ),
                buildIntroPage(
                  image: "assets/onbording3.png",
                  title: S.of(context).get_started5,
                  subtitle: S.of(context).get_started6,
                  showNextButton: true,
                ),
              ],
            ),
          ),
          buildPageIndicators(),
        ],
      ),
    );
  }

  Widget buildIntroPage({required String image, required String title, required String subtitle, bool showNextButton = false}) {
    return Stack(
      children: <Widget>[
        Positioned(
          bottom: 400,
          left: 0,
          right: 0,
          child: Container(
            width: double.infinity,
            height: 400,
            decoration: BoxDecoration(
              color: Color(0xffF4E1D2),
              borderRadius: BorderRadius.all(Radius.circular(40)),
              image: DecorationImage(
                image: AssetImage(image),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        Positioned(
          top: 380,
          left: 20,
          right: 20,
          child: Text(
            title,
            style: TextStyle(
              fontFamily: 'Georgia',
              fontSize: isArabic()?30: 26,
              color: Colors.white,
              fontWeight: FontWeight.bold,
              shadows: [
                Shadow(offset: Offset(2, 2), blurRadius: 5, color: Colors.black45),
              ],
            ),
            textAlign: TextAlign.center,
          ),
        ),
        Positioned(
          top: 460,
          left: 20,
          right: 20,
          child: Text(
            subtitle,
            style: TextStyle(
              fontFamily: 'Georgia',
              fontSize: isArabic()?22:20,
              color: Color(0xff845162),
              fontWeight: FontWeight.bold,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        if (showNextButton)
          Positioned(
            bottom: 40,
            left: 120,
            right: 120,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xff845162),
                padding: EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: Text(
                S.of(context).Next,
                style: TextStyle(
                  fontSize: isArabic()?20:18,
                  fontFamily: 'Georgia',
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LogedScreen()),
                );
              },
            ),
          ),
      ],
    );
  }

  Widget buildPageIndicators() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 50.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List<Widget>.generate(3, (int index) {
          return Container(
            margin: EdgeInsets.symmetric(horizontal: 5.0),
            width: 12.0,
            height: 12.0,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _currentPage == index ? Color(0xff845162) : Colors.white,
              boxShadow: [
                BoxShadow(
                  color: _currentPage == index ? Color(0xff845162) : Colors.transparent,
                  blurRadius: 5.0,
                  spreadRadius: 1.0,
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
  bool isArabic(){
    return Intl.getCurrentLocale() == 'ar';
  }
}
