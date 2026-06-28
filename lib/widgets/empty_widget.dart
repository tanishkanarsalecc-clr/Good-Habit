import 'package:flutter/material.dart';

class EmptyWidget extends StatelessWidget {

  const EmptyWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return Center(

      child:

      Padding(

        padding:
        const EdgeInsets.all(30),

        child:

        Column(

          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            Container(

              width: 150,

              height: 150,

              decoration:

              BoxDecoration(

                shape:
                BoxShape.circle,

                color:
                Colors.white
                    .withOpacity(.08),

              ),

              child:

              const Icon(

                Icons.eco,

                size: 75,

                color:
                Color(
                  0xff67E08A,
                ),

              ),

            ),

            const SizedBox(
              height: 25,
            ),

            const Text(

              "No habits yet",

              style:

              TextStyle(

                fontSize: 26,

                fontWeight:
                FontWeight.bold,

              ),

            ),

            const SizedBox(
              height: 12,
            ),

            Text(

              "Create your first habit and start building consistency.",

              textAlign:
              TextAlign.center,

              style:

              TextStyle(

                color:
                Colors.grey.shade500,

                fontSize: 16,

              ),

            ),

            const SizedBox(
              height: 20,
            ),

            Container(

              padding:

              const EdgeInsets.symmetric(

                horizontal: 20,

                vertical: 10,

              ),

              decoration:

              BoxDecoration(

                borderRadius:

                BorderRadius.circular(
                  20,
                ),

                color:

                Colors.green
                    .withOpacity(.15),

              ),

              child:

              const Text(
                "🌱 One small habit today",
              ),

            ),

          ],

        ),

      ),

    );
  }
}