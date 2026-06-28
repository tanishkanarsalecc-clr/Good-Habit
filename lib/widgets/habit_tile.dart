import 'package:flutter/material.dart';
import '../habit_model.dart';

class HabitTile extends StatelessWidget {

  final Habit habit;

  final VoidCallback toggle;

  final VoidCallback delete;

  const HabitTile({

    super.key,

    required this.habit,

    required this.toggle,

    required this.delete,

  });

  @override
  Widget build(BuildContext context) {

    return Dismissible(

      key:
      ValueKey(
        habit.id,
      ),

      onDismissed:
          (_) => delete(),

      background:

      Container(

        alignment:
        Alignment.centerRight,

        padding:
        const EdgeInsets.only(
          right: 30,
        ),

        decoration:

        BoxDecoration(

          color:
          Colors.red,

          borderRadius:
          BorderRadius.circular(
            25,
          ),

        ),

        child:

        const Icon(
          Icons.delete,
        ),

      ),

      child:

      Container(

        margin:
        const EdgeInsets.only(
          bottom: 14,
        ),

        padding:
        const EdgeInsets.all(
          18,
        ),

        decoration:

        BoxDecoration(

          borderRadius:
          BorderRadius.circular(
            30,
          ),

          color:
          Colors.white
              .withOpacity(.08),

        ),

        child:

        Row(

          children: [

            GestureDetector(

              onTap:
              toggle,

              child:

              CircleAvatar(

                radius: 26,

                backgroundColor:

                habit.completed

                    ? Colors.green

                    : Colors.white24,

                child:

                Icon(

                  habit.completed

                      ? Icons.check

                      : Icons.eco,

                ),

              ),

            ),

            const SizedBox(
              width: 16,
            ),

            Expanded(

              child:

              Column(

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  Text(

                    habit.title,

                    style:

                    const TextStyle(
                      fontSize: 18,
                    ),

                  ),

                  const SizedBox(
                    height: 4,
                  ),

                  Text(

                    habit.category,

                  ),

                  const SizedBox(
                    height: 6,
                  ),

                  Text(
                    "🔥 ${habit.streak}",
                  )

                ],

              ),

            )

          ],

        ),

      ),

    );
  }
}