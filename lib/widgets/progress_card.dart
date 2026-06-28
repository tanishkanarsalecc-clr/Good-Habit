import 'package:flutter/material.dart';

class ProgressCard extends StatelessWidget {

  final int completed;
  final int total;

  const ProgressCard({
    super.key,
    required this.completed,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {

    final progress =
    total == 0 ? 0.0 : completed / total;

    final percent =
    (progress * 100).round();

    return Container(

      padding:
      const EdgeInsets.all(20),

      decoration: BoxDecoration(

        borderRadius:
        BorderRadius.circular(28),

        color:
        Colors.white.withOpacity(.08),

      ),

      child: Row(

        children: [

          SizedBox(

            width: 90,

            height: 90,

            child: Stack(

              fit: StackFit.expand,

              children: [

                CircularProgressIndicator(

                  value: progress,

                  strokeWidth: 10,

                ),

                Center(

                  child: Text(

                    "$percent%",

                    style: const TextStyle(

                      fontWeight:
                      FontWeight.bold,

                      fontSize: 20,

                    ),

                  ),

                ),

              ],

            ),

          ),

          const SizedBox(width: 20),

          Expanded(

            child: Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                const Text(

                  "Today's Progress",

                  style: TextStyle(
                    fontSize: 20,
                    fontWeight:
                    FontWeight.bold,
                  ),

                ),

                const SizedBox(height: 10),

                Text(

                  "$completed of $total habits completed",

                ),

                const SizedBox(height: 8),

                Text(

                  percent >= 80
                      ? "Excellent consistency 🔥"
                      : percent >= 50
                      ? "Keep going 🌱"
                      : "Small steps matter",

                ),

              ],

            ),

          ),

        ],

      ),

    );
  }
}