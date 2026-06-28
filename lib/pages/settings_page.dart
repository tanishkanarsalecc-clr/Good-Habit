import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../theme.dart';
import '../widgets/background_widget.dart';
import '../services/notification_service.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({
    super.key,
  });

  Widget settingTile(
      BuildContext context,
      IconData icon,
      String title,
      String subtitle,
      Widget trailing,
      ) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 18,
      ),

      decoration: BoxDecoration(
        borderRadius:
        BorderRadius.circular(28),

        color:
        Colors.white.withOpacity(.10),
      ),

      child: ListTile(
        contentPadding:
        const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 8,
        ),

        leading: Icon(
          icon,
          size: 28,
          color: Colors.white,
        ),

        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight:
            FontWeight.w600,
          ),
        ),

        subtitle: Text(
          subtitle,
          style: const TextStyle(
            color:
            Colors.white70,
          ),
        ),

        trailing: trailing,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme =
    Provider.of<AppTheme>(context);

    return Scaffold(
      body: BackgroundWidget(

        // ← CHANGED TO ASSET
        image:
        "assets/backgrounds/settings.jpg",

        child: SafeArea(
          child: Padding(
            padding:
            const EdgeInsets.all(22),

            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Row(
                  children: [

                    IconButton(
                      color: Colors.white,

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

                    const SizedBox(
                      width: 10,
                    ),

                    const Text(
                      "Settings",

                      style:
                      TextStyle(
                        color:
                        Colors.white,

                        fontSize: 30,

                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(
                  height: 40,
                ),

                settingTile(

                  context,

                  Icons.dark_mode,

                  "Dark Mode",

                  "Switch app appearance",

                  Switch(

                    value:
                    theme.mode ==
                        ThemeMode.dark,

                    onChanged:
                        (_) {

                      theme.toggle();

                    },

                  ),

                ),

                settingTile(

                  context,

                  Icons.notifications,

                  "Habit Reminder",

                  "Send test reminder",

                  IconButton(

                    icon:
                    const Icon(
                      Icons
                          .notifications_active,

                      color:
                      Colors.white,
                    ),

                    onPressed:
                        () async {

                      await NotificationService
                          .testNotification();

                      if (context
                          .mounted) {

                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(

                          const SnackBar(

                            content:
                            Text(
                              "Reminder sent 🌱",
                            ),

                          ),

                        );
                      }
                    },

                  ),

                ),

                settingTile(

                  context,

                  Icons.palette,

                  "Theme",

                  "Nature Style",

                  const Icon(
                    Icons.check_circle,

                    color:
                    Colors.green,
                  ),

                ),

                settingTile(

                  context,

                  Icons.cleaning_services,

                  "Reset",

                  "Coming Soon",

                  const Icon(
                    Icons
                        .arrow_forward_ios,

                    color:
                    Colors.white,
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