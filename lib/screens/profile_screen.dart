import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../services/firestore_service.dart';
import 'edit_profile_screen.dart';
import 'workout_history_screen.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'progress_screen.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:share_plus/share_plus.dart';

import 'auth/login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() =>
      _ProfileScreenState();
}

class _ProfileScreenState
    extends State<ProfileScreen> {

  final FirestoreService firestoreService =
  FirestoreService();
  Future<void> showVersionDialog() async {
    final info =
    await PackageInfo.fromPlatform();

    if (!mounted) return;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("App Version"),
        content: Text(
          "FitTrack\nVersion ${info.version}",
        ),
        actions: [
          TextButton(
            onPressed: () =>
                Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }
  Future<void> pickAndUploadImage(String uid) async {
    try {
      final picker = ImagePicker();

      final image = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 70,
      );

      if (image == null) return;

      final file = File(image.path);

      print("Image Selected: ${image.path}");

      final ref = FirebaseStorage.instance
          .ref()
          .child("profile_photos")
          .child("$uid.jpg");
      print("Storage Path: ${ref.fullPath}");

      final taskSnapshot =
      await ref.putFile(file);

      print("Image Uploaded To Storage");

      final downloadUrl =
      await taskSnapshot.ref.getDownloadURL();

      print("DOWNLOAD URL = $downloadUrl");

      print("DOWNLOAD URL = $downloadUrl");

      await FirebaseFirestore.instance
          .collection("users")
          .doc(uid)
          .set(
        {
          "photoUrl": downloadUrl,
        },
        SetOptions(merge: true),
      );

      print("PHOTO URL SAVED TO FIRESTORE");

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              "Photo Uploaded Successfully",
            ),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      print("PHOTO UPLOAD ERROR: $e");

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Error: $e"),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
  Future<void> showFeedbackDialog() async {

    final controller =
    TextEditingController();

    await showDialog(
      context: context,

      builder: (context) {

        return AlertDialog(

          title:
          const Text("Feedback"),

          content: TextField(
            controller:
            controller,

            maxLines: 4,

            decoration:
            const InputDecoration(
              hintText:
              "Write your feedback",
            ),
          ),

          actions: [

            TextButton(
              onPressed: () =>
                  Navigator.pop(
                      context),

              child:
              const Text("Cancel"),
            ),

            ElevatedButton(
              onPressed: () async {

                await FirebaseFirestore
                    .instance
                    .collection("feedback")
                    .add({

                  "uid":
                  FirebaseAuth
                      .instance
                      .currentUser!
                      .uid,

                  "message":
                  controller.text.trim(),

                  "createdAt":
                  Timestamp.now(),
                });

                Navigator.pop(context);

                ScaffoldMessenger.of(context)
                    .showSnackBar(
                  const SnackBar(
                    backgroundColor: Colors.green,
                    content: Text(
                      "Feedback submitted successfully 🎉",
                    ),
                  ),
                );
              },

              child:
              const Text(
                  "Submit"),
            ),
          ],
        );
      },
    );
  }
  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),

      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(uid)
            .snapshots(),

        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (!snapshot.hasData ||
              !snapshot.data!.exists) {
            return const Center(
              child: Text(
                "Profile not found",
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            );
          }

          final data =
          snapshot.data!.data()
          as Map<String, dynamic>;

          final name =
              data['name'] ?? "User";

          final age =
              data['age'] ?? 0;

          final weight =
              data['weight'] ?? 0;

          final height =
              data['height'] ?? 0;

          final level =
              data['fitnessLevel'] ??
                  "Beginner";

          final goal =
              data['fitnessGoal'] ??
                  "Stay Fit";
          double bmi = 0;
          String bmiCategory;

          if (bmi < 18.5) {
            bmiCategory = "Underwt";
          } else if (bmi < 25) {
            bmiCategory = "Normal";
          } else if (bmi < 30) {
            bmiCategory = "Overwt";
          } else {
            bmiCategory = "Obese";
          }

          if (height > 0) {
            bmi =
                weight /
                    ((height / 100) *
                        (height / 100));
          }

          return SafeArea(
            child: SingleChildScrollView(
              padding:
              const EdgeInsets.all(20),

              child: Column(
                children: [

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),

                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFF0F0F0F),
                          Color(0xFF3A0000),
                        ],
                      ),
                    ),

                    child: Column(
                      children: [

                        Align(
                          alignment: Alignment.centerLeft,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [

                              Image.asset(
                                "assets/images/logo.png",
                                height: 32,
                              ),

                              const SizedBox(width: 8),

                              const Text(
                                "Profile",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 10),

                Row(
                  children: [

                    Stack(
                      children: [

                        Container(
                          width: 80,
                          height: 80,

                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.red,
                              width: 2,
                            ),
                          ),

                          child: CircleAvatar(
                            radius: 40,

                            backgroundImage:
                            data['photoUrl'] != null &&
                                data['photoUrl'].toString().isNotEmpty
                                ? NetworkImage(
                              data['photoUrl'],
                            )
                                : const AssetImage(
                              "assets/images/default_avatar.png",
                            ) as ImageProvider,
                          ),
                        ),

                        Positioned(
                          right: 0,
                          bottom: 0,

                          child: GestureDetector(
                            onTap: () =>
                                pickAndUploadImage(uid),

                            child: Container(
                              padding:
                              const EdgeInsets.all(6),

                              decoration:
                              const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),

                              child: const Icon(
                                Icons.camera_alt,
                                size: 16,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 16),

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          Text(
                            name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 2),

                          Row(
                            children: [

                              const Icon(
                                Icons.fitness_center,
                                color: Colors.white70,
                                size: 18,
                              ),

                              const SizedBox(width: 8),

                              Text(
                                level,
                                style:
                                const TextStyle(
                                  color:
                                  Colors.white70,
                                  fontSize: 15,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 4),

                          Container(
                            padding:
                            const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),

                            decoration:
                            BoxDecoration(
                              color:
                              Colors.white24,

                              borderRadius:
                              BorderRadius.circular(
                                  20),
                            ),

                            child: Text(
                              goal,
                              style:
                              const TextStyle(
                                color:
                                Colors.white,
                              ),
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

                  const SizedBox(height: 15),


                  Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      const Text(
                        "Fitness Stats",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 15),

                      Row(
                        children: [

                          Expanded(
                            child: statCard(
                              Icons.monitor_weight,
                              Colors.greenAccent,
                              "Weight",
                              "$weight",
                              "kg",
                            ),
                          ),

                          const SizedBox(width: 8),

                          Expanded(
                            child: statCard(
                              Icons.height,
                              Colors.blueAccent,
                              "Height",
                              "$height",
                              "cm",
                            ),
                          ),

                          const SizedBox(width: 8),

                          Expanded(
                            child: statCard(
                              Icons.favorite,
                              Colors.purpleAccent,
                              "BMI",
                              bmi.toStringAsFixed(1),
                              bmiCategory,
                            ),
                          ),

                          const SizedBox(width: 8),

                          Expanded(
                            child: FutureBuilder<double>(
                              future:
                              firestoreService.getTotalCaloriesBurned(),
                              builder: (context, snapshot) {

                                return statCard(
                                  Icons.local_fire_department,
                                  Colors.orange,
                                  "Calories",
                                  snapshot.hasData
                                      ? snapshot.data!
                                      .toStringAsFixed(0)
                                      : "0",
                                  "kcal",
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Quick Actions",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),
                  buildTile(
                    Icons.edit,
                    "Edit Profile",
                        () {

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                          const EditProfileScreen(),
                        ),
                      ).then((_) {
                        setState(() {});
                      });
                    },
                  ),

                  buildTile(
                    Icons.bar_chart,
                    "Progress Analytics",
                        () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ProgressScreen(),
                        ),
                      );
                    },
                  ),

                  buildTile(
                    Icons.history,
                    "Workout History",
                        () {

                      print("History Clicked");

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return const WorkoutHistoryScreen();
                          },
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 20),

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "More",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  buildTile(
                    Icons.feedback,
                    "Feedback",
                        () {

                      showFeedbackDialog();

                    },
                  ),

                  buildTile(
                    Icons.share,
                    "Share App",
                        () {
                      Share.share(
                        "Check out FitTrack 💪\nTrack workouts, diet, water intake and fitness progress all in one place!",
                      );
                    },
                  ),

                  buildTile(
                    Icons.info_outline,
                    "App Version",
                        () {
                      showVersionDialog();
                    },
                  ),
                  buildTile(
                    Icons.logout,
                    "Logout",
                        () async {

                      await FirebaseAuth
                          .instance
                          .signOut();

                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                          const LoginScreen(),
                        ),
                            (route) => false,
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget buildStat(
      String title,
      String value,
      ) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          title,
          style: const TextStyle(
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  Widget buildTile(
      IconData icon,
      String title,
      VoidCallback onTap,
      ) {
    return Card(
      color: const Color(0xFF171717),
      child: ListTile(
        leading: Icon(
          icon,
          color: Colors.red,
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          color: Colors.grey,
          size: 16,
        ),
        onTap: onTap,
      ),
    );
  }
  Widget statCard(
      IconData icon,
      Color iconColor,
      String title,
      String value,
      String subtitle,
      ) {
    return Container(
      height: 140,

      decoration: BoxDecoration(
        color: const Color(0xFF171717),
        borderRadius:
        BorderRadius.circular(15),
      ),

      child: Padding(
        padding:
        const EdgeInsets.all(10),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 6),

            Icon(
              icon,
              color: iconColor,
              size: 24,
            ),

            const SizedBox(height: 8),

            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 4),

            Text(
              subtitle,
              style: TextStyle(
                color: iconColor,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget statBox(
      String title,
      String value,
      ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 18,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF171717),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            title,
            style: const TextStyle(
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}