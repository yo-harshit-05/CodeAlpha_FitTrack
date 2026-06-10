import 'package:flutter/material.dart';
import 'complete_profile_screen.dart';

class GetStartedScreen extends StatelessWidget {
  const GetStartedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              /// HERO IMAGE

              SizedBox(
                height: 320,
                width: double.infinity,
                child: Image.asset(
                  "assets/images/female.png",
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 20),

              /// PROGRESS BAR

              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    Container(
                      width: 80,
                      height: 5,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius:
                        BorderRadius.circular(20),
                      ),
                    ),

                    const SizedBox(width: 10),

                    Container(
                      width: 80,
                      height: 5,
                      decoration: BoxDecoration(
                        color: Colors.white12,
                        borderRadius:
                        BorderRadius.circular(20),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 35),

              /// TITLE

              const Text(
                "Transform",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const Text(
                "Your Body",
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 35,
                ),
                child: Text(
                  "Train smarter, stay consistent and achieve your fitness goals with FitTrack.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 15,
                    height: 1.5,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              /// FEATURES

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                ),
                child: Row(
                  children: [

                    Expanded(
                      child: featureCard(
                        Icons.fitness_center,
                        "Workout",
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: featureCard(
                        Icons.restaurant,
                        "Diet",
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: featureCard(
                        Icons.show_chart,
                        "Progress",
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              /// BUTTON

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                ),
                child: SizedBox(
                  width: double.infinity,
                  height: 58,

                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                          const CompleteProfileScreen(),
                        ),
                      );
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,

                      shape:
                      RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(18),
                      ),
                    ),

                    child: const Text(
                      "GET STARTED",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }

  static Widget featureCard(
      IconData icon,
      String title,
      ) {
    return Container(
      height: 100,

      decoration: BoxDecoration(
        color: const Color(0xFF111111),

        borderRadius:
        BorderRadius.circular(18),

        border: Border.all(
          color: Colors.white10,
        ),
      ),

      child: Column(
        mainAxisAlignment:
        MainAxisAlignment.center,

        children: [

          Icon(
            icon,
            color: Colors.red,
            size: 28,
          ),

          const SizedBox(height: 10),

          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight:
              FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}