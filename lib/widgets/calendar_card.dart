import 'package:flutter/material.dart';

class CalendarCard extends StatelessWidget {

  final List<String> days;

  const CalendarCard({
    super.key,
    required this.days,
  });

  @override
  Widget build(BuildContext context) {

    final now = DateTime.now();

    return Container(

      padding:
      const EdgeInsets.all(20),

      decoration:
      BoxDecoration(

        borderRadius:
        BorderRadius.circular(30),

        color:
        Colors.white.withOpacity(.08),

      ),

      child: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Text(

            "Calendar",

            style:
            Theme.of(context)
                .textTheme
                .titleLarge,

          ),

          const SizedBox(height: 10),

          Text(
            "${now.day}/${now.month}/${now.year}",
          ),

          const SizedBox(height: 4),

          Text(
            [
              "Mon",
              "Tue",
              "Wed",
              "Thu",
              "Fri",
              "Sat",
              "Sun"
            ][now.weekday - 1],
          ),

          const SizedBox(height: 16),

          Wrap(

            spacing: 8,

            runSpacing: 8,

            children:

            days.isEmpty

                ? [

              const Chip(
                label:
                Text(
                  "No completed dates",
                ),
              )

            ]

                :

            days.map(

                  (e) {

                return Chip(
                  label:
                  Text(e),
                );

              },

            ).toList(),

          )

        ],

      ),

    );
  }
}