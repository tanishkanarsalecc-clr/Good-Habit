import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../storage.dart';
import '../widgets/background_widget.dart';

class CalendarPage extends StatelessWidget {

  const CalendarPage({
    super.key,
  });

  String dayName(int day) {

    const names = [

      "Monday",
      "Tuesday",
      "Wednesday",
      "Thursday",
      "Friday",
      "Saturday",
      "Sunday",

    ];

    return names[day - 1];
  }

  String monthName(int month) {

    const months = [

      "January",
      "February",
      "March",
      "April",
      "May",
      "June",

      "July",
      "August",
      "September",
      "October",
      "November",
      "December",

    ];

    return months[month - 1];
  }

  @override
  Widget build(BuildContext context) {

    final storage =
    Provider.of<Storage>(
      context,
    );

    final now =
    DateTime.now();

    final completed =

    storage.habits

        .map(
          (e) => e.lastCompleted,
    )

        .where(
          (e) => e.isNotEmpty,
    )

        .toList();

    return Scaffold(

      body:

      BackgroundWidget(

        image: "assets/backgrounds/calendar.jpg",

        child:

        SafeArea(

          child:

          Padding(

            padding:
            const EdgeInsets.all(22),

            child:

            Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Row(

                  children: [

                    IconButton(

                      onPressed: () {

                        Navigator.pop(
                          context,
                        );

                      },

                      icon:
                      const Icon(
                        Icons.arrow_back,
                      ),

                    ),

                    const Text(

                      "Calendar",

                      style:
                      TextStyle(

                        fontSize: 28,

                        fontWeight:
                        FontWeight.bold,

                      ),

                    ),

                  ],

                ),

                const SizedBox(
                  height: 30,
                ),

                Container(

                  width:
                  double.infinity,

                  padding:
                  const EdgeInsets.all(
                    22,
                  ),

                  decoration:

                  BoxDecoration(

                    borderRadius:

                    BorderRadius.circular(
                      28,
                    ),

                    color:
                    Colors.white
                        .withOpacity(.10),

                  ),

                  child:

                  Column(

                    children: [

                      Text(

                        "${now.day}",

                        style:

                        const TextStyle(

                          fontSize: 72,

                          fontWeight:
                          FontWeight.bold,

                        ),

                      ),

                      Text(

                        dayName(
                          now.weekday,
                        ),

                      ),

                      Text(

                        monthName(
                          now.month,
                        ),

                      ),

                    ],

                  ),

                ),

                const SizedBox(
                  height: 30,
                ),

                const Text(

                  "Completed Days",

                  style:
                  TextStyle(

                    fontSize: 22,

                    fontWeight:
                    FontWeight.bold,

                  ),

                ),

                const SizedBox(
                  height: 20,
                ),

                Expanded(

                  child:

                  completed.isEmpty

                      ?

                  const Center(

                    child:

                    Text(
                      "No completed habits",
                    ),

                  )

                      :

                  ListView.builder(

                    itemCount:
                    completed.length,

                    itemBuilder:
                        (
                        context,
                        index,
                        ) {

                      return Card(

                        margin:

                        const EdgeInsets.only(
                          bottom: 14,
                        ),

                        child:

                        ListTile(

                          leading:

                          const Icon(
                            Icons.check,
                          ),

                          title:

                          Text(
                            completed[index],
                          ),

                        ),

                      );

                    },

                  ),

                ),

              ],

            ),

          ),

        ),

      ),

    );
  }
}