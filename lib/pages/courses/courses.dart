import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:flutter/material.dart';
import 'package:learn_app/pages/courses/Tech.dart';
import 'package:learn_app/pages/courses/carr_aww.dart';
import 'package:learn_app/pages/courses/comm.dart';
import 'package:learn_app/pages/courses/critical.dart';
import 'package:learn_app/pages/courses/cur_aww.dart';
import 'package:learn_app/pages/courses/digital.dart';
import 'package:learn_app/pages/courses/env_aww.dart';
import 'package:learn_app/pages/courses/ever_sci.dart';
import 'package:learn_app/pages/courses/health.dart';
import 'package:learn_app/pages/courses/media.dart';
import 'package:learn_app/pages/courses/out.dart';
import 'package:learn_app/pages/courses/per.dart';
import 'package:learn_app/pages/courses/prob.dart';
import 'package:learn_app/pages/courses/social.dart';
import 'package:learn_app/pages/courses/time.dart';
import 'dart:io'; // For closing the app

class Courses extends StatelessWidget {
  final int initialIndex;
  const Courses({super.key, this.initialIndex = 0});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Courses',
      home: Car(initialIndex: initialIndex),
    );
  }
}

class Car extends StatefulWidget {
  final int initialIndex;
  const Car({super.key, this.initialIndex = 0});

  @override
  State<Car> createState() => _CarState();
}

class _CarState extends State<Car> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 15,
      vsync: this,
      initialIndex: widget.initialIndex,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<bool> _onWillPop() async {
    // Close the app when back button is pressed
    exit(0);
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Courses Modules',
            style: TextStyle(fontSize: 30, color: Colors.yellow),
          ),
          backgroundColor: Colors.black,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(48.0),
            child: ButtonsTabBar(
              controller: _tabController,
              backgroundColor: Colors.yellow,
              unselectedBackgroundColor: const Color.fromARGB(255, 57, 57, 57),
              unselectedLabelStyle: const TextStyle(color: Colors.white),
              splashColor: const Color.fromARGB(255, 255, 236, 62),
              contentPadding: const EdgeInsets.symmetric(horizontal: 20),
              labelStyle: const TextStyle(color: Colors.black),
              tabs: const [
                Tab(text: 'Personal Finance'),
                Tab(text: 'Problem Solving'),
                Tab(text: 'Communication and Creativity'),
                Tab(text: 'Outdoors and Survival Skills'),
                Tab(text: 'Social Responsibilities'),
                Tab(text: 'Technology'),
                Tab(text: 'Career Awareness'),
                Tab(text: 'Environmental Awareness'),
                Tab(text: 'Critical Thinking'),
                Tab(text: 'Health and Awareness'),
                Tab(text: 'Everyday Science'),
                Tab(text: 'Cultural Awareness'),
                Tab(text: 'Digital Literacy'),
                Tab(text: 'Time Management and Organisation'),
                Tab(text: 'Media and Advertising Literacy'),
              ],
            ),
          ),
        ),
        body: TabBarView(
          controller: _tabController,
          children: const [
            Personal(),
            Problem(),
            Comm(),
            Out(),
            Social(),
            Tech(),
            CarrAww(),
            EnvAww(),
            Critical(),
            Health(),
            EverSci(),
            CurAww(),
            Digital(),
            Time(),
            Media(),
          ],
        ),
      ),
    );
  }
}
