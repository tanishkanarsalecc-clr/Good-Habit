import 'package:flutter/material.dart';

class BottomButtons extends StatelessWidget {

  final VoidCallback add;

  const BottomButtons({

    super.key,

    required this.add,

  });

  @override
  Widget build(BuildContext context) {

    return FloatingActionButton.extended(

      elevation: 12,

      onPressed: add,

      icon:

      const Icon(
        Icons.add,
      ),

      label:

      const Text(
        "Add Habit",
      ),

      shape:

      RoundedRectangleBorder(

        borderRadius:

        BorderRadius.circular(
          30,
        ),

      ),

    );
  }
}