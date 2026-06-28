import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'theme.dart';
import 'storage.dart';

import 'pages/home_page.dart';
import 'pages/welcome_page.dart';

class HabitApp extends StatelessWidget {
  final Storage storage;

  const HabitApp({
    super.key,
    required this.storage,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<AppTheme>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: "Good Habit",

      theme: AppTheme.lightTheme,

      darkTheme: AppTheme.darkTheme,

      themeMode: theme.mode,

      routes: {
        "/home": (_) => HomePage(
          storage: storage,
        ),
      },

      home: storage.habits.isEmpty
          ? WelcomePage(
        start: () {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (_) => HomePage(
                storage: storage,
              ),
            ),
          );
        },
      )
          : HomePage(
        storage: storage,
      ),
    );
  }
}