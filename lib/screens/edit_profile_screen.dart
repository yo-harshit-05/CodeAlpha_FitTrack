import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() =>
      _EditProfileScreenState();
}

class _EditProfileScreenState
    extends State<EditProfileScreen> {

  final nameController =
  TextEditingController();

  final ageController =
  TextEditingController();

  final weightController =
  TextEditingController();

  final heightController =
  TextEditingController();

  String fitnessLevel = "Beginner";
  String fitnessGoal = "Stay Fit";

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  Future<void> loadProfile() async {

    final uid =
        FirebaseAuth.instance.currentUser!.uid;

    final doc =
    await FirebaseFirestore.instance
        .collection("users")
        .doc(uid)
        .get();

    final data = doc.data()!;

    nameController.text =
        data["name"].toString();

    ageController.text =
        data["age"].toString();

    weightController.text =
        data["weight"].toString();

    heightController.text =
        data["height"].toString();

    fitnessLevel =
    data["fitnessLevel"];

    fitnessGoal =
    data["fitnessGoal"];

    setState(() {});
  }

  Future<void> saveProfile() async {

    final uid =
        FirebaseAuth.instance.currentUser!.uid;

    await FirebaseFirestore.instance
        .collection("users")
        .doc(uid)
        .update({

      "name":
      nameController.text.trim(),

      "age":
      int.parse(ageController.text),

      "weight":
      double.parse(
          weightController.text),

      "height":
      double.parse(
          heightController.text),

      "fitnessLevel":
      fitnessLevel,

      "fitnessGoal":
      fitnessGoal,
    });

    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
      const Color(0xFF0D0D0D),

      appBar: AppBar(
        title: const Text(
          "Edit Profile",
        ),
      ),

      body: SingleChildScrollView(
        padding:
        const EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller:
              nameController,
              decoration:
              const InputDecoration(
                labelText:
                "Name",
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller:
              ageController,
              keyboardType:
              TextInputType.number,
              decoration:
              const InputDecoration(
                labelText:
                "Age",
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller:
              weightController,
              keyboardType:
              TextInputType.number,
              decoration:
              const InputDecoration(
                labelText:
                "Weight",
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller:
              heightController,
              keyboardType:
              TextInputType.number,
              decoration:
              const InputDecoration(
                labelText:
                "Height",
              ),
            ),

            const SizedBox(height: 25),

            ElevatedButton(
              onPressed:
              saveProfile,

              child: const Text(
                "Save",
              ),
            ),
          ],
        ),
      ),
    );
  }
}