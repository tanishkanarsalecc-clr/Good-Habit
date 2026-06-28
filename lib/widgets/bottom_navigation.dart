import 'package:flutter/material.dart';

class BottomNavigation
    extends StatelessWidget {

  final int selected;

  final Function(int)
  change;

  const BottomNavigation({

    super.key,

    required this.selected,

    required this.change,

  });

  @override
  Widget build(
      BuildContext context) {

    return NavigationBar(

      selectedIndex:
      selected,

      onDestinationSelected:
      change,

      destinations:

      const [

        NavigationDestination(
          icon:
          Icon(Icons.home),
          label:
          "Home",
        ),

        NavigationDestination(
          icon:
          Icon(Icons.calendar_month),
          label:
          "Calendar",
        ),

        NavigationDestination(
          icon:
          Icon(Icons.person),
          label:
          "Profile",
        ),

      ],

    );
  }
}