import 'package:flutter/material.dart';

class WelcomePage extends StatelessWidget {
  final VoidCallback start;

  const WelcomePage({
    super.key,
    required this.start,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          // Background
          Positioned.fill(
            child: Image.asset(
              "assets/images/welcome.jpg",
              fit: BoxFit.cover,

              errorBuilder:
                  (context, error, stackTrace) {
                return Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xff0f2027),
                        Color(0xff203a43),
                        Color(0xff2c5364),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                );
              },
            ),
          ),

          // Overlay
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                color:
                Colors.black.withValues(
                  alpha: 0.45,
                ),
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding:
              const EdgeInsets.all(30),

              child: Column(
                children: [

                  const Spacer(),

                  Container(
                    padding:
                    const EdgeInsets.all(
                      22,
                    ),

                    decoration:
                    BoxDecoration(
                      color:
                      Colors.white
                          .withValues(
                        alpha: 0.10,
                      ),

                      borderRadius:
                      BorderRadius.circular(
                        30,
                      ),
                    ),

                    child: Column(
                      children: [

                        const Text(
                          "🌱",
                          style: TextStyle(
                            fontSize: 80,
                          ),
                        ),

                        const SizedBox(
                          height: 20,
                        ),

                        const Text(
                          "Good Habit",
                          textAlign:
                          TextAlign.center,
                          style:
                          TextStyle(
                            color:
                            Colors.white,
                            fontSize:
                            40,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),

                        const SizedBox(
                          height: 14,
                        ),

                        const Text(
                          "Build good habits.\nBuild a better future.",
                          textAlign:
                          TextAlign.center,
                          style:
                          TextStyle(
                            color:
                            Colors.white70,
                            fontSize:
                            18,
                            height:
                            1.6,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),

                  SizedBox(
                    width:
                    double.infinity,

                    child:
                    ElevatedButton(

                      onPressed:
                      start,

                      style:
                      ElevatedButton
                          .styleFrom(
                        elevation: 10,

                        minimumSize:
                        const Size(
                          0,
                          62,
                        ),

                        backgroundColor:
                        const Color(
                          0xff7ED957,
                        ),

                        foregroundColor:
                        Colors.black,

                        shape:
                        RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(
                            40,
                          ),
                        ),
                      ),

                      child:
                      const Text(
                        "Start Journey",
                        style:
                        TextStyle(
                          fontSize:
                          18,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(
                    height: 30,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}