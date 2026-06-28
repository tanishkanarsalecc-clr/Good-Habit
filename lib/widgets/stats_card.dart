import 'package:flutter/material.dart';

class StatsCard extends StatelessWidget {

  final int count;

  final int streak;

  const StatsCard({

    super.key,

    required this.count,

    required this.streak,

  });

  Widget box(
      BuildContext context,
      String number,
      String title,
      IconData icon,
      ) {

    return Expanded(

      child:

      Container(

        padding:
        const EdgeInsets.all(
          18,
        ),

        decoration:

        BoxDecoration(

          borderRadius:

          BorderRadius.circular(
            25,
          ),

          color:

          Colors.white
              .withOpacity(.08),

        ),

        child:

        Column(

          children: [

            Icon(icon),

            const SizedBox(
              height: 10,
            ),

            Text(

              number,

              style:

              const TextStyle(

                fontSize: 26,

                fontWeight:
                FontWeight.bold,

              ),

            ),

            Text(title)

          ],

        ),

      ),

    );
  }

  @override
  Widget build(
      BuildContext context) {

    return Row(

      children: [

        box(
          context,
          "$count",
          "Habits",
          Icons.task_alt,
        ),

        const SizedBox(
          width: 14,
        ),

        box(
          context,
          "$streak",
          "Streak",
          Icons.local_fire_department,
        ),

        const SizedBox(
          width: 14,
        ),

        box(
          context,
          "${count == 0 ? 0 : ((streak / count) * 10).round()}%",
          "Growth",
          Icons.trending_up,
        ),

      ],

    );
  }
}