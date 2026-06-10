import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'get_started_screen.dart';
import '../../navigation/main_navigation_screen.dart';

class CompleteProfileScreen extends StatefulWidget {
  const CompleteProfileScreen({super.key});

  @override
  State<CompleteProfileScreen> createState() =>
      _CompleteProfileScreenState();
}

class _CompleteProfileScreenState
    extends State<CompleteProfileScreen> {
  Future<void> saveProfile() async {

    final uid =
        FirebaseAuth.instance.currentUser!.uid;

    await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .set({

      'name': nameController.text.trim(),

      'age':
      int.tryParse(ageController.text) ?? 0,

      'weight':
      double.tryParse(weightController.text) ??
          0,

      'height':
      double.tryParse(heightController.text) ??
          0,

      'gender': selectedGender,

      'fitnessLevel': fitnessLevel,

      'fitnessGoal': fitnessGoal,

      'photoUrl': "",

      'createdAt':
      Timestamp.now(),
    });

    if (mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) =>
          const MainNavigationScreen(),
        ),
            (route) => false,
      );
    }
  }

  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final weightController = TextEditingController();
  final heightController = TextEditingController();

  String selectedGender = "Male";
  String fitnessLevel = "Beginner";
  String fitnessGoal = "Stay Fit";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 10,
          ),

          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              /// TOP BAR

              Row(
                children: [

                  IconButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                          const GetStartedScreen(),
                        ),
                      );
                    },
                    icon: const Icon(
                      Icons.arrow_back_ios,
                      color: Colors.white,
                    ),
                  ),

                  const Expanded(
                    child: Center(
                      child: Text(
                        "Complete Profile",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight:
                          FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 40),
                ],
              ),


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
                        color: Colors.red,
                        borderRadius:
                        BorderRadius.circular(20),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              /// PROFILE IMAGE

              Center(
                child: Column(
                  children: [

                    Container(
                      width: 90,
                      height: 90,

                      decoration:
                      BoxDecoration(
                        color:
                        const Color(
                            0xFF111111),
                        shape:
                        BoxShape.circle,

                        border: Border.all(
                          color:
                          Colors.white10,
                        ),
                      ),

                      child: const Center(
                        child: Icon(
                          Icons.camera_alt,
                          color: Colors.red,
                          size: 35,
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      "Add Profile Photo",
                      style: TextStyle(
                        color:
                        Colors.white54,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              /// FULL NAME

              buildField(
                controller: nameController,
                hint: "Full Name",
                icon: Icons.person_outline,
              ),

              const SizedBox(height: 12),

              /// AGE + WEIGHT

              Row(
                children: [

                  Expanded(
                    child: buildField(
                      controller:
                      ageController,
                      hint: "Age",
                      icon:
                      Icons.calendar_today,
                      keyboardType:
                      TextInputType.number,
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: buildField(
                      controller:
                      weightController,
                      hint: "Weight (kg)",
                      icon:
                      Icons.monitor_weight,
                      keyboardType:
                      TextInputType.number,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              /// HEIGHT + GENDER

              Row(
                children: [

                  Expanded(
                    child: buildField(
                      controller:
                      heightController,
                      hint: "Height (cm)",
                      icon:
                      Icons.height,
                      keyboardType:
                      TextInputType.number,
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: Container(
                      height: 55,

                      decoration:
                      BoxDecoration(
                        color:
                        const Color(
                            0xFF111111),

                        borderRadius:
                        BorderRadius.circular(
                            12),

                        border: Border.all(
                          color:
                          Colors.white10,
                        ),
                      ),

                      child:
                      DropdownButtonHideUnderline(
                        child:
                        DropdownButton<String>(
                          value:
                          selectedGender,

                          dropdownColor:
                          const Color(
                              0xFF111111),

                          isExpanded:
                          true,

                          style:
                          const TextStyle(
                            color:
                            Colors.white,
                          ),

                          padding:
                          const EdgeInsets
                              .symmetric(
                            horizontal:
                            12,
                          ),

                          items: const [
                            DropdownMenuItem(
                              value:
                              "Male",
                              child:
                              Text(
                                "Male",
                              ),
                            ),
                            DropdownMenuItem(
                              value:
                              "Female",
                              child:
                              Text(
                                "Female",
                              ),
                            ),
                            DropdownMenuItem(
                              value:
                              "Other",
                              child:
                              Text(
                                "Other",
                              ),
                            ),
                          ],

                          onChanged:
                              (value) {
                            setState(() {
                              selectedGender =
                              value!;
                            });
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              const Text(
                "Fitness Level",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Row(
                children: [

                  Expanded(
                    child: levelCard(
                      "Beginner",
                      Icons.directions_walk,
                      Colors.green,
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: levelCard(
                      "Intermediate",
                      Icons.fitness_center,
                      Colors.orange,
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: levelCard(
                      "Advanced",
                      Icons.whatshot,
                      Colors.red,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              const Text(
                "Fitness Goal",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              GridView.count(
                shrinkWrap: true,
                physics:
                const NeverScrollableScrollPhysics(),

                crossAxisCount: 2,

                crossAxisSpacing: 10,
                mainAxisSpacing: 10,

                childAspectRatio: 2.2,

                children: [

                  goalCard(
                    "Weight Loss",
                    Icons.local_fire_department,
                  ),

                  goalCard(
                    "Muscle Gain",
                    Icons.fitness_center,
                  ),

                  goalCard(
                    "Stay Fit",
                    Icons.favorite,
                  ),

                  goalCard(
                    "Endurance",
                    Icons.directions_run,
                  ),
                ],
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton(
                  onPressed: () async {

                    if (nameController.text.isEmpty ||
                        ageController.text.isEmpty ||
                        weightController.text.isEmpty ||
                        heightController.text.isEmpty) {
                      return;
                    }

                    await saveProfile();
                  },

                  style:
                  ElevatedButton.styleFrom(
                    backgroundColor:
                    Colors.red,

                    shape:
                    RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(
                          14),
                    ),
                  ),

                  child: const Text(
                    "SAVE & CONTINUE",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    TextInputType keyboardType =
        TextInputType.text,


  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),

      decoration: BoxDecoration(
        color: const Color(0xFF171717),
        borderRadius: BorderRadius.circular(16),

        border: Border.all(
          color: Colors.white10,
        ),
      ),

      child: TextField(
        controller: controller,
        keyboardType: keyboardType,

        style: const TextStyle(
          color: Colors.white,
        ),

        decoration: InputDecoration(
          prefixIcon: Icon(
            icon,
            color: Colors.grey,
          ),

          hintText: hint,

          hintStyle: const TextStyle(
            color: Colors.grey,
          ),

          border: InputBorder.none,
        ),
      ),
    );
  }
  Widget levelChip(String level) {
    return ChoiceChip(
      label: Text(level),
      selected: fitnessLevel == level,
      selectedColor: Colors.red,
      backgroundColor: const Color(0xFF171717),
      labelStyle: const TextStyle(
        color: Colors.white,
      ),
      onSelected: (_) {
        setState(() {
          fitnessLevel = level;
        });
      },
    );
  }

  Widget goalChip(String goal) {
    return ChoiceChip(
      label: Text(goal),
      selected: fitnessGoal == goal,
      selectedColor: Colors.red,
      backgroundColor: const Color(0xFF171717),
      labelStyle: const TextStyle(
        color: Colors.white,
      ),
      onSelected: (_) {
        setState(() {
          fitnessGoal = goal;
        });
      },
    );
  }
  Widget levelCard(
      String title,
      IconData icon,
      Color iconColor,
      ) {
    final selected =
        fitnessLevel == title;

    return GestureDetector(
      onTap: () {
        setState(() {
          fitnessLevel = title;
        });
      },

      child: Container(
        height: 95,

        decoration: BoxDecoration(
          color: const Color(0xFF111111),

          borderRadius:
          BorderRadius.circular(14),

          border: Border.all(
            color: selected
                ? Colors.red
                : Colors.white10,
            width: 1.5,
          ),

          boxShadow: selected
              ? [
            BoxShadow(
              color: Colors.red
                  .withOpacity(0.25),
              blurRadius: 12,
            )
          ]
              : [],
        ),

        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            Icon(
              icon,
              color: iconColor,
              size: 26,
            ),

            const SizedBox(height: 8),

            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: selected
                    ? Colors.white
                    : Colors.white70,

                fontSize: 12,
                fontWeight:
                FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget goalCard(
      String title,
      IconData icon,
      ) {
    final selected =
        fitnessGoal == title;

    return GestureDetector(
      onTap: () {
        setState(() {
          fitnessGoal = title;
        });
      },

      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF111111),

          borderRadius:
          BorderRadius.circular(14),

          border: Border.all(
            color: selected
                ? Colors.red
                : Colors.white10,
            width: 1.5,
          ),

          boxShadow: selected
              ? [
            BoxShadow(
              color: Colors.red
                  .withOpacity(0.25),
              blurRadius: 12,
            )
          ]
              : [],
        ),

        child: Row(
          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            Icon(
              icon,
              color: Colors.red,
              size: 20,
            ),

            const SizedBox(width: 8),

            Flexible(
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: selected
                      ? Colors.white
                      : Colors.white70,

                  fontSize: 12,
                  fontWeight:
                  FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}