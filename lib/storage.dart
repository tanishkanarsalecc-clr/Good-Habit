import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'habit_model.dart';

class Storage extends ChangeNotifier {

  late SharedPreferences prefs;

  List<Habit> habits = [];

  Future init() async {
    prefs = await SharedPreferences.getInstance();
    load();
  }

  void load() {
    final data = prefs.getString("habits");

    if (data != null) {
      habits = (jsonDecode(data) as List)
          .map((e) => Habit.fromJson(e))
          .toList();
    }
  }

  Future save() {
    return prefs.setString(
      "habits",
      jsonEncode(
        habits.map((e) => e.toJson()).toList(),
      ),
    );
  }

  void addHabit(
      String title,
      String description,
      String category,
      ) {

    habits.add(
      Habit(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: title,
        description: description,
        category: category,
        createdDate: DateTime.now().toString(),
      ),
    );

    save();
    notifyListeners();
  }

  void deleteHabit(String id) {
    habits.removeWhere((e) => e.id == id);

    save();

    notifyListeners();
  }

  void toggleHabit(String id) {

    final habit =
    habits.firstWhere((e) => e.id == id);

    final today =
    DateTime.now()
        .toIso8601String()
        .substring(0, 10);

    habit.completed =
    !habit.completed;

    if (habit.completed) {

      if (habit.lastCompleted != today) {

        habit.streak++;

        habit.lastCompleted = today;
      }
    }

    save();

    notifyListeners();
  }

  int completedCount() {
    return habits
        .where((e) => e.completed)
        .length;
  }

  int totalStreak() {
    return habits.fold(
      0,
          (v, e) => v + e.streak,
    );
  }

  double progressPercent() {

    if (habits.isEmpty) {
      return 0;
    }

    return completedCount()
        / habits.length;
  }

  String progressText() {

    return "${(progressPercent() * 100).round()}%";
  }

  List<String> completedDates() {

    return habits
        .map(
          (e) => e.lastCompleted,
    )
        .where(
          (e) => e.isNotEmpty,
    )
        .toSet()
        .toList();
  }
}