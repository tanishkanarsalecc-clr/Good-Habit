import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../theme.dart';
import '../storage.dart';

import '../pages/profile_page.dart';
import '../pages/settings_page.dart';
import '../pages/about_page.dart';
import '../pages/calendar_page.dart';

class AppBarWidget extends StatelessWidget {
  const AppBarWidget({
    super.key,
  });

  String greeting() {
    final hour =
        DateTime.now().hour;

    if (hour < 12) {
      return "Good Morning ☀️";
    }

    if (hour < 18) {
      return "Good Afternoon 🌿";
    }

    return "Good Evening 🌙";
  }

  @override
  Widget build(BuildContext context) {
    return Row(

      mainAxisAlignment:
      MainAxisAlignment.spaceBetween,

      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [

        Expanded(

          child:

          Column(

            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              Text(

                greeting(),

                style:
                const TextStyle(

                  fontSize: 28,

                  fontWeight:
                  FontWeight.bold,

                ),

              ),

              const SizedBox(
                height: 5,
              ),

              Text(

                "Keep growing every day 🌱",

                style:

                TextStyle(

                  color:
                  Colors.grey.shade500,

                  fontSize: 14,

                ),

              ),

            ],

          ),

        ),

        Row(

          children: [

            IconButton(

              onPressed: () {

                Provider.of<AppTheme>(
                  context,
                  listen: false,
                ).toggle();

              },

              icon:

              const Icon(
                Icons.dark_mode,
              ),

            ),

            PopupMenuButton<String>(

              icon:

              const Icon(
                Icons.menu,
              ),

              itemBuilder:
                  (_) => [

                const PopupMenuItem(

                  value:
                  "profile",

                  child:

                  Row(

                    children: [

                      Icon(
                        Icons.person,
                      ),

                      SizedBox(
                        width: 10,
                      ),

                      Text(
                        "Profile",
                      ),

                    ],

                  ),

                ),

                const PopupMenuItem(

                  value:
                  "settings",

                  child:

                  Row(

                    children: [

                      Icon(
                        Icons.settings,
                      ),

                      SizedBox(
                        width: 10,
                      ),

                      Text(
                        "Settings",
                      ),

                    ],

                  ),

                ),

                const PopupMenuItem(

                  value:
                  "calendar",

                  child:

                  Row(

                    children: [

                      Icon(
                        Icons.calendar_month,
                      ),

                      SizedBox(
                        width: 10,
                      ),

                      Text(
                        "Calendar",
                      ),

                    ],

                  ),

                ),

                const PopupMenuItem(

                  value:
                  "about",

                  child:

                  Row(

                    children: [

                      Icon(
                        Icons.info,
                      ),

                      SizedBox(
                        width: 10,
                      ),

                      Text(
                        "About Us",
                      ),

                    ],

                  ),

                ),

              ],

              onSelected: (value) {

                Widget? page;

                if (value == "profile") {
                  page =
                  const ProfilePage();
                }

                if (value == "settings") {
                  page =
                  const SettingsPage();
                }

                if (value == "calendar") {
                  page =
                  const CalendarPage();
                }

                if (value == "about") {
                  page =
                  const AboutPage();
                }

                if (page != null) {

                  Navigator.push(

                    context,

                    MaterialPageRoute(

                      builder: (context) =>

                          ChangeNotifierProvider.value(

                            value: Provider.of<Storage>(
                              context,
                              listen: false,
                            ),

                            child: page!,

                          ),

                    ),

                  );

                }

              },

            ),

          ],

        ),

      ],

    );
  }
}