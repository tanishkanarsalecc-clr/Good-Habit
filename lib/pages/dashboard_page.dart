import 'package:flutter/material.dart';

import '../storage.dart';

import 'home_page.dart';
import 'calendar_page.dart';
import 'profile_page.dart';

import '../widgets/bottom_navigation.dart';

class DashboardPage extends StatefulWidget {

  final Storage storage;

  const DashboardPage({

    super.key,

    required this.storage,

  });

  @override
  State<DashboardPage> createState() =>
      _DashboardPageState();
}

class _DashboardPageState
    extends State<DashboardPage> {

  int index = 0;

  @override
  Widget build(BuildContext context) {

    final pages = [

      HomePage(
        storage:
        widget.storage,
      ),

      const CalendarPage(),

      const ProfilePage(),

    ];

    return Scaffold(

      body:

      pages[index],

      bottomNavigationBar:

      BottomNavigation(

        selected:
        index,

        change: (
            value,
            ) {

          setState(() {

            index =
                value;

          });

        },

      ),

    );
  }
}