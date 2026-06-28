import 'package:flutter/material.dart';

import '../widgets/background_widget.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({
    super.key,
  });

  Widget box(
      String title,
      String value,
      ) {
    return Container(
      width: 150,

      padding:
      const EdgeInsets.all(18),

      decoration:
      BoxDecoration(
        borderRadius:
        BorderRadius.circular(22),

        color:
        Colors.white
            .withValues(
          alpha: 0.12,
        ),
      ),

      child: Column(

        children: [

          Text(
            value,

            style:
            const TextStyle(

              fontSize: 28,

              color:
              Colors.white,

              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(
            height: 8,
          ),

          Text(
            title,

            style:
            const TextStyle(
              color:
              Colors.white70,

              fontSize: 15,
            ),
          ),

        ],
      ),
    );
  }

  @override
  Widget build(
      BuildContext context,
      ) {

    return Scaffold(

      body:

      BackgroundWidget(

        // CHANGE HERE
        image:
        "assets/backgrounds/profile.jpg",

        child:

        SafeArea(

          child:

          Padding(

            padding:
            const EdgeInsets.all(
              24,
            ),

            child:

            Column(

              children: [

                const SizedBox(
                  height: 30,
                ),

                CircleAvatar(

                  radius: 66,

                  backgroundColor:
                  Colors.white,

                  child:

                  CircleAvatar(

                    radius: 62,

                    backgroundImage:

                    const AssetImage(

                      // CHANGE HERE
                      "assets/illustrations/profile.jpg",

                    ),

                  ),

                ),

                const SizedBox(
                  height: 22,
                ),

                const Text(

                  "Good Habit User",

                  style:
                  TextStyle(

                    color:
                    Colors.white,

                    fontSize: 30,

                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(
                  height: 8,
                ),

                const Text(

                  "Track • Improve • Grow",

                  style:
                  TextStyle(

                    color:
                    Colors.white70,

                    fontSize: 16,
                  ),
                ),

                const SizedBox(
                  height: 42,
                ),

                Row(

                  mainAxisAlignment:
                  MainAxisAlignment
                      .spaceEvenly,

                  children: [

                    box(
                      "Completed",
                      "0",
                    ),

                    box(
                      "Streak",
                      "0",
                    ),

                  ],
                ),

                const SizedBox(
                  height: 32,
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

                    color:
                    Colors.white
                        .withValues(
                      alpha: 0.12,
                    ),

                    borderRadius:
                    BorderRadius.circular(
                      26,
                    ),

                  ),

                  child:

                  const Text(

                    "Small habits repeated every day create extraordinary results 🌱",

                    textAlign:
                    TextAlign.center,

                    style:
                    TextStyle(

                      color:
                      Colors.white,

                      fontSize:
                      16,

                      height:
                      1.5,
                    ),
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