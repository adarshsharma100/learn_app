import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar_item.dart';
import 'package:flutter/material.dart';
import 'package:learn_app/pages/about.dart';
import 'package:learn_app/pages/contact.dart';
import 'package:learn_app/pages/home.dart';
import 'package:learn_app/pages/login.dart';
import 'package:firebase_core/firebase_core.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const Test(),
    );
  }
}

class Test extends StatefulWidget {
  final int selectedIndex;

  const Test({super.key, this.selectedIndex = 0});

  @override
  _TestState createState() => _TestState();
}

class _TestState extends State<Test> {
  late int _page;
  GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();

  static const List<Widget> _widgetOptions = <Widget>[
    Home(),
    Login(),
    About(),
    ContactForm(),
  ];

  @override
  void initState() {
    super.initState();
    _page = widget.selectedIndex;
  }

  void _navigateToPage(int index) {
    setState(() {
      _page = index;
    });

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => Test(selectedIndex: index)),
    );
  }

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
              backgroundColor: Colors.transparent,
              color: Colors.yellow.withOpacity(0.9),
              animationCurve: Curves.easeInOut,
              animationDuration: const Duration(milliseconds: 400),
              key: _bottomNavigationKey,
              index: _page, // Update navbar selection
              items: const [
                CurvedNavigationBarItem(
                  child:
                      Icon(Icons.home_outlined, size: 25, color: Colors.black),
                  label: 'Home',
                  labelStyle: TextStyle(fontSize: 13, color: Colors.black),
                ),
                CurvedNavigationBarItem(
                  child: Icon(Icons.login_sharp),
                  label: 'Login',
                  labelStyle: TextStyle(fontSize: 13, color: Colors.black),
                ),
                CurvedNavigationBarItem(
                  child: Icon(Icons.contacts_sharp),
                  label: 'About',
                  labelStyle: TextStyle(fontSize: 13, color: Colors.black),
                ),
                CurvedNavigationBarItem(
                  child: Icon(Icons.perm_phone_msg_outlined),
                  label: 'Contact',
                  labelStyle: TextStyle(fontSize: 13, color: Colors.black),
                ),
              ],
              onTap: _navigateToPage,
            ),
          ),
        ],
      ),
    );
  }
}
