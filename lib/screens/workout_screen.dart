import 'package:flutter/material.dart';
import '../models/exercise_model.dart';
import '../data/exercise_data.dart';
import '../services/firestore_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class WorkoutScreen extends StatefulWidget {
  const WorkoutScreen({super.key});

  @override
  State<WorkoutScreen> createState() => _WorkoutScreenState();
}

class _WorkoutScreenState extends State<WorkoutScreen> {
  final FirestoreService firestoreService =
  FirestoreService();
  String selectedCategory = "Strength";
  ExerciseModel? selectedExercise;
  int reps = 20;
  int duration = 10;
  double calculateCalories() {

    if (selectedExercise == null) {
      return 0;
    }

    final exercise =
    selectedExercise!.name.toLowerCase();

    // REP BASED EXERCISES

    if (selectedExercise!.trackingType == "reps") {

      switch (exercise) {

        case "push ups":
          return reps * 0.5;

        case "squats":
          return reps * 0.45;

        case "lunges":
          return reps * 0.4;

        case "burpees":
          return reps * 1.0;

        case "jumping jacks":
          return reps * 0.3;

        case "pull ups":
          return reps * 0.8;

        case "russian twists":
          return reps * 0.25;

        default:
          return reps * 0.4;
      }
    }

    // TIME BASED EXERCISES

    switch (exercise) {

      case "running":
        return duration * 12;

      case "cycling":
        return duration * 10;

      case "plank":
        return duration * 4;

      case "cobra pose":
        return duration * 2;

      case "tree pose":
        return duration * 2;

      case "lotus pose":
        return duration * 1.5;

      case "mountain pose":
        return duration * 1.5;

      case "sun salutation":
        return duration * 6;

      default:
        return duration * 5;
    }
  }
  Future<void> logWorkout() async {
    try {
      print("LOG WORKOUT FUNCTION STARTED");

      if (selectedExercise == null) return;

      await firestoreService.logWorkout(
        exerciseName: selectedExercise!.name,
        category: selectedExercise!.category,
        trackingType: selectedExercise!.trackingType,
        value: selectedExercise!.trackingType == "reps"
            ? reps
            : duration,
        calories: calculateCalories(),
      );

      print("WORKOUT SAVED TO FIRESTORE");

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Workout Logged Successfully 💪",
          ),
        ),
      );
    } catch (e) {
      print("ERROR: $e");

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error: $e"),
        ),
      );
    }
  }
  @override
  void initState() {
    super.initState();
    selectedExercise = getExercises().first;
  }
  List<ExerciseModel> getExercises() {
    return allExercises
        .where(
          (exercise) =>
      exercise.category == selectedCategory,
    )
        .toList();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                color: Colors.black,
                child: Row(
                  children: [

                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          color: const Color(0xFF171717),
                          borderRadius:
                          BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.arrow_back_ios_new,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: RichText(
                        text: const TextSpan(
                          children: [
                            TextSpan(
                              text: "Workout ",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                            TextSpan(
                              text: "Tracker",
                              style: TextStyle(
                                color: Colors.red,
                                fontSize: 24,
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    Container(
                      padding:
                      const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF171717),
                        borderRadius:
                        BorderRadius.circular(14),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [

                          Icon(
                            Icons.local_fire_department,
                            color: Colors.red,
                          ),

                          SizedBox(width: 5),

                      StreamBuilder(
                        stream: firestoreService.getTodayWorkouts(),
                        builder: (context, snapshot) {

                          double totalCalories = 0;

                          if (snapshot.hasData) {
                            final docs =
                                snapshot.data!.docs;

                            for (var doc in docs) {
                              totalCalories +=
                                  (doc['calories'] as num)
                                      .toDouble();
                            }
                          }

                          return Text(
                            totalCalories
                                .toStringAsFixed(0),
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          );
                        },
                      ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // HERO SECTION

              SizedBox(
                height: MediaQuery.of(context).size.height * 0.17,
                width: double.infinity,
                child: Stack(
                  children: [

                    Image.asset(
                      "assets/images/workout_hero.png",
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.contain,
                    ),

                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [
                            Colors.black.withOpacity(0.85),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          const SizedBox(height: 8),

                          const Text(
                            "TRAIN HARD",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const Text(
                            "TODAY",
                            style: TextStyle(
                              color: Colors.red,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),


                          const Text(
                            "Every rep counts!",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),

                          Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: Colors.black54,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.local_fire_department,
                                  color: Colors.red,
                                ),
                                SizedBox(width: 8),
                                StreamBuilder(
                                  stream:
                                  firestoreService.getTodayWorkouts(),
                                  builder: (context, snapshot) {

                                    double totalCalories = 0;

                                    if (snapshot.hasData) {
                                      final docs =
                                          snapshot.data!.docs;

                                      for (var doc in docs) {
                                        totalCalories +=
                                            (doc['calories'] as num)
                                                .toDouble();
                                      }
                                    }

                                    return Text(
                                      "${totalCalories.toStringAsFixed(0)} kcal",
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 5),

              // CATEGORY SECTION

              SizedBox(
                height: 70,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    children: [

                      Expanded(
                        child: CategoryChip(
                          title: "Strength",
                          icon: Icons.fitness_center,
                          selected: selectedCategory == "Strength",
                          onTap: () {
                            setState(() {
                              selectedCategory = "Strength";
                              final exercises = getExercises();

                              if (exercises.isNotEmpty) {
                                selectedExercise = exercises.first;
                              }
                            });
                          },
                        ),
                      ),

                      const SizedBox(width: 8),

                      Expanded(
                        child: CategoryChip(
                          title: "Cardio",
                          icon: Icons.directions_run,
                          selected: selectedCategory == "Cardio",
                          onTap: () {
                            setState(() {
                              selectedCategory = "Cardio";
                              final exercises = getExercises();

                              if (exercises.isNotEmpty) {
                                selectedExercise = exercises.first;
                              }
                            });
                          },
                        ),
                      ),

                      const SizedBox(width: 8),

                      Expanded(
                        child: CategoryChip(
                          title: "Yoga",
                          icon: Icons.self_improvement,
                          selected: selectedCategory == "Yoga",
                          onTap: () {
                            setState(() {
                              selectedCategory = "Yoga";
                              final exercises = getExercises();

                              if (exercises.isNotEmpty) {
                                selectedExercise = exercises.first;
                              }
                            });
                          },
                        ),
                      ),

                      const SizedBox(width: 8),

                      Expanded(
                        child: CategoryChip(
                          title: "Core",
                          icon: Icons.accessibility_new,
                          selected: selectedCategory == "Core",
                          onTap: () {
                            setState(() {
                              selectedCategory = "Core";
                              final exercises = getExercises();

                              if (exercises.isNotEmpty) {
                                selectedExercise = exercises.first;
                              }
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // CHOOSE EXERCISE

              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "CHOOSE EXERCISE",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => AllExercisesScreen(
                              category: selectedCategory,
                              exercises: getExercises(),
                            ),
                          ),
                        );
                      },
                      child: const Text(
                        "View All",
                        style: TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                height: 170,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: getExercises().length,
                  itemBuilder: (context, index) {

                    final exercise = getExercises()[index];

                    return Padding(
                      padding: EdgeInsets.only(
                        left: index == 0 ? 16 : 0,
                        right: 14,
                      ),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedExercise = exercise;
                          });
                        },
                        child: ExerciseCard(
                          title: exercise.name,
                          subtitle: exercise.category,
                          image: exercise.image,
                          selected:
                          selectedExercise?.name ==
                              exercise.name,
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),

              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF171717),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.red.withOpacity(0.3),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                  const Text(
                  "SELECTED EXERCISE",
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                  CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage(
                    selectedExercise?.image??
                        "assets/images/pushups.png",
                  ),
                ),

                        const SizedBox(width: 15),

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Text(
                                selectedExercise?.name ?? "Push Ups",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 4),

                              Text(
                                selectedExercise?.category?? "Workout",
                                style: const TextStyle(
                                  color: Colors.red,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 70,
                            decoration: BoxDecoration(
                              color: Colors.black,
                              borderRadius:
                              BorderRadius.circular(16),
                            ),
                            child: Row(
                              mainAxisAlignment:
                              MainAxisAlignment.spaceEvenly,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    if (reps > 1) {
                                      setState(() {
                                        if (selectedExercise?.trackingType == "reps") {
                                          if (reps > 1) {
                                            reps--;
                                          }
                                        } else {
                                          if (duration > 1) {
                                            duration--;
                                          }
                                        }                                      });
                                    }
                                  },
                                  child: const Icon(
                                    Icons.remove_circle,
                                    color: Colors.red,
                                    size: 32,
                                  ),
                                ),
                                Text(
                                  selectedExercise?.trackingType == "reps"
                                      ? "$reps Reps"
                                      : "$duration Min",
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      if (selectedExercise?.trackingType == "reps") {
                                        reps++;
                                      } else {
                                        duration++;
                                      }                                    });
                                  },
                                  child: const Icon(
                                    Icons.add_circle,
                                    color: Colors.red,
                                    size: 32,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(width: 10),

                        Container(
                          width: 100,
                          height: 70,
                          decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius:
                            BorderRadius.circular(16),
                          ),
                          child: Column(
                            mainAxisAlignment:
                            MainAxisAlignment.center,
                            children: [
                              Text(
                                "${calculateCalories().toStringAsFixed(0)} kcal",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Text(
                                "Calories",
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () async {
                      print("BUTTON CLICKED");

                      await logWorkout();

                      print("LOG WORKOUT FINISHED");
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      "LOG WORKOUT",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),

        const SizedBox(height: 25),

        Padding(
          padding:
          const EdgeInsets.symmetric(horizontal: 16),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "WORKOUT DONE TODAY",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),

        const SizedBox(height: 15),

        StreamBuilder(
          stream: firestoreService.getTodayWorkouts(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(
                child: CircularProgressIndicator(
                  color: Colors.red,
                ),
              );
            }

            final workouts = snapshot.data?.docs ?? [];
            if (workouts.isEmpty) {
              return const Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  "No workout logged today",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
              );
            }

            return Column(
              children: workouts.map((doc) {
                return Container(
                  margin:
                  const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  padding:
                  const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF171717),
                    borderRadius:
                    BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.fitness_center,
                        color: Colors.red,
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Text(
                              doc['exerciseName'],
                              style:
                              const TextStyle(
                                color: Colors.white,
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                            Text(
                              "${doc['value']} ${doc['trackingType']}",
                              style:
                              const TextStyle(
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [

                          Text(
                            "${(doc['calories'] as num).toStringAsFixed(0)} kcal",
                            style: const TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(width: 8),

                          GestureDetector(
                            onTap: () async {
                              await firestoreService.deleteWorkout(
                                doc.id,
                              );
                            },
                            child: const Icon(
                              Icons.delete_outline,
                              color: Colors.red,
                              size: 22,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                );
              }).toList(),
            );
          },
        ),

        const SizedBox(height: 30),          ],),
        ),
      ),
    );
  }
}

class CategoryChip extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const CategoryChip({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: onTap,
        child: Container(
      decoration: BoxDecoration(
        color: const Color(0xFF171717),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: selected ? Colors.red : Colors.white10,
          width: 1,
        ),
        boxShadow: selected
            ? [
          BoxShadow(
            color: Colors.red.withOpacity(0.4),
            blurRadius: 12,
            spreadRadius: 1,
          )
        ]
            : [],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: selected ? Colors.red : Colors.white70,
            size: 20,
          ),

          const SizedBox(height: 6),

          Text(
            title,
            style: TextStyle(
              color: selected ? Colors.white : Colors.white70,
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    ),
    );
  }
}
class ExerciseCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String image;
  final bool selected;

  const ExerciseCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.image,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 130,
      margin: const EdgeInsets.only(right: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF171717),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: selected ? Colors.red : Colors.white10,
          width: 1.5,
        ),
      ),
      child: Column(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(20),
              ),
              child: Image.asset(
                image,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
class AllExercisesScreen extends StatelessWidget {
  final String category;
  final List<ExerciseModel> exercises;
  const AllExercisesScreen({
    super.key,
    required this.category,
    required this.exercises,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(
          "$category Exercises",
          style: const TextStyle(color: Colors.white),
        ),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: exercises.length,
        gridDelegate:
        const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
          childAspectRatio: 0.8,
        ),
        itemBuilder: (context, index) {
          final exercise = exercises[index];

          return Container(
            decoration: BoxDecoration(
              color: const Color(0xFF171717),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius:
                    const BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                    child: Image.asset(
                      exercise.image,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    children: [
                      Text(
                        exercise.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        exercise.category,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}