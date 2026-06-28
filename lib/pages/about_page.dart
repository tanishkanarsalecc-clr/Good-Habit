import 'package:flutter/material.dart';

import '../widgets/background_widget.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    const features = [
      "Track daily habits",
      "Beautiful progress dashboard",
      "Motivation cards",
      "Habit reminders",
      "Clean nature inspired design",
    ];

    return Scaffold(
      body: BackgroundWidget(
        image: "assets/backgrounds/about.jpg",
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  color: Colors.white,
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back),
                ),

                const SizedBox(height: 30),

                const Text(
                  "About Good Habit",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 28),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28),
                    color: Colors.white.withOpacity(0.12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "🌱 Build Better Habits",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 18),

                      const Text(
                        "Good Habit helps you create routines, track progress, stay motivated and improve every day.",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 17,
                          height: 1.8,
                        ),
                      ),

                      const SizedBox(height: 20),

                      const Text(
                        "Features",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 14),

                      ...features.map(
                            (f) => Text(
                          "• $f",
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                            height: 1.8,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                const Center(
                  child: Text(
                    "Version 1.0 🌿",
                    style: TextStyle(
                      color: Colors.white60,
                      fontSize: 15,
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
