import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar_item.dart';
import 'package:flutter/material.dart';
import 'package:learn_app/pages/home.dart';
import 'package:learn_app/pages/login.dart';

class Test extends StatefulWidget {
  const Test({super.key});

  @override
  _TestState createState() => _TestState();
}

class _TestState extends State<Test> {
  int _page = 0;
  GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();

  static const List<Widget> _widgetOptions = <Widget>[
    Home(),
    Login(),
    Placeholder(), // Replace with actual pages
    Placeholder(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned.fill(
            child: _widgetOptions[_page], // Full-screen content
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: CurvedNavigationBar(
              backgroundColor:
                  Colors.transparent, // Ensure content is visible below
              color: Colors.yellow,
              animationCurve: Curves.easeInOut,
              animationDuration: const Duration(milliseconds: 400),
              key: _bottomNavigationKey,
              items: const [
                CurvedNavigationBarItem(
                  child:
                      Icon(Icons.home_outlined, size: 25, color: Colors.black),
                  label: 'Home',
                  labelStyle: TextStyle(fontSize: 13, color: Colors.black),
                ),
                CurvedNavigationBarItem(
                  child: Icon(Icons.search),
                  label: 'Login',
                  labelStyle: TextStyle(fontSize: 13, color: Colors.black),
                ),
                CurvedNavigationBarItem(
                  child: Icon(Icons.chat_bubble_outline),
                  label: 'About',
                  labelStyle: TextStyle(fontSize: 13, color: Colors.black),
                ),
                CurvedNavigationBarItem(
                  child: Icon(Icons.newspaper),
                  label: 'Contact',
                  labelStyle: TextStyle(fontSize: 13, color: Colors.black),
                ),
              ],
              onTap: (index) {
                setState(() {
                  _page = index;
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}
