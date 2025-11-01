
import 'package:animated_notch_bottom_bar/animated_notch_bottom_bar/animated_notch_bottom_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:untitled6/ui/Cart.dart';
import 'package:untitled6/ui/Favourite.dart';
import 'package:untitled6/ui/Home.dart';
import 'package:untitled6/ui/Search.dart';
import 'package:untitled6/ui/new.dart';
import 'Home.dart';

class HomeScreen extends StatefulWidget {
  final int Index;
  const HomeScreen({super.key, required this.Index});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final PageController _pageController;
  late final NotchBottomBarController _controller;
  final int maxCount = 5;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: widget.Index);
    _controller = NotchBottomBarController(index: widget.Index);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  List<Widget> get bottomBarPages => [
    Home(),
    Search(),
    Cart(),
    Favorites(),
    Page5(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffE3B6B1),
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: List.generate(
          bottomBarPages.length,
              (index) => bottomBarPages[index],
        ),
      ),
      extendBody: true,
      bottomNavigationBar: (bottomBarPages.length <= maxCount)
          ? Padding(
        padding: const EdgeInsets.only(top: 10.0, bottom: 10, left: 4, right: 5),
        child: AnimatedNotchBottomBar(
          notchBottomBarController: _controller,
          color: const Color(0xff845162),
          showLabel: false,
          notchColor: const Color(0xff845162),
          removeMargins: true,
          durationInMilliSeconds: 300,
          kIconSize: 28.0,
          kBottomRadius: 50.0,
          bottomBarItems: [
            BottomBarItem(
              inActiveItem: Center(
                child: Icon(
                  Icons.home_outlined,
                  color: Colors.white,
                  size: 28.0,
                ),
              ),
              activeItem: Center(
                child: Icon(
                  Icons.home_filled,
                  color: Colors.white,
                  size: 26.0,
                ),
              ),
            ),
            BottomBarItem(
              inActiveItem: Center(
                child: Icon(
                  Icons.search_outlined,
                  color: Colors.white,
                  size: 28.0,
                ),
              ),
              activeItem: Icon(
                Icons.search,
                color: Colors.white,
                size: 28.0,
              ),
            ),
            BottomBarItem(
              inActiveItem: Center(
                child: Icon(
                  Icons.shopping_cart,
                  color: Colors.white,
                  size: 28.0,
                ),
              ),
              activeItem: Center(
                child: Icon(
                  Icons.shopping_cart,
                  color: Colors.white,
                  size: 28.0,
                ),
              ),
            ),
            BottomBarItem(
              inActiveItem: Center(
                child: Icon(
                  Icons.favorite,
                  color: Colors.white,
                  size: 28.0,
                ),
              ),
              activeItem: Icon(
                Icons.favorite,
                color: Colors.white,
                size: 28.0,
              ),
            ),
            BottomBarItem(
              inActiveItem: Center(
                child: Icon(
                  Icons.reorder,
                  color: Colors.white,
                  size: 28.0,
                ),
              ),
              activeItem: Icon(
                Icons.reorder,
                color: Colors.white,
                size: 28.0,
              ),
            ),
          ],
          onTap: (index) {
            _pageController.jumpToPage(index);
          },
        ),
      )
          : null,
    );
  }

  bool isArabic() {
    return Intl.getCurrentLocale() == 'ar';
  }
}

