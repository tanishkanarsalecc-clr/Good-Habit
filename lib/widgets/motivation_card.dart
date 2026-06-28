import 'package:flutter/material.dart';
import '../utils/quotes.dart';

class MotivationCard extends StatelessWidget {

  const MotivationCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return SizedBox(

      height: 220,

      child:

      PageView.builder(

        itemCount:
        quotes.length,

        itemBuilder:
            (_, i) {

          return Container(

            margin:
            const EdgeInsets.all(
              8,
            ),

            decoration:

            BoxDecoration(

              borderRadius:
              BorderRadius.circular(
                30,
              ),

              image:

              const DecorationImage(

                image:

                NetworkImage(

                  "https://images.unsplash.com/photo-1500530855697-b586d89ba3ee",

                ),

                fit:
                BoxFit.cover,

              ),

            ),

            child:

            Container(

              padding:
              const EdgeInsets.all(
                24,
              ),

              decoration:

              BoxDecoration(

                borderRadius:
                BorderRadius.circular(
                  30,
                ),

                color:
                Colors.black38,

              ),

              child:

              Center(

                child:

                Text(

                  quotes[i],

                  textAlign:
                  TextAlign.center,

                  style:

                  const TextStyle(

                    color:
                    Colors.white,

                    fontSize:
                    22,

                    fontWeight:
                    FontWeight.bold,

                  ),

                ),

              ),

            ),

          );

        },

      ),

    );
  }
}