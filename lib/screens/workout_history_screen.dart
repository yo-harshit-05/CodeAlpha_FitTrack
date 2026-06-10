import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class WorkoutHistoryScreen extends StatelessWidget {
  const WorkoutHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),

      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          "Workout History",
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(uid)
            .collection('workouts')
            .orderBy(
          'timestamp',
          descending: true,
        )
            .snapshots(),
        builder: (context, snapshot) {

          if (snapshot.hasError) {
            return Center(
              child: Text(
                snapshot.error.toString(),
                style: const TextStyle(
                  color: Colors.red,
                ),
              ),
            );
          }

          if (!snapshot.hasData) {            return const Center(
              child: CircularProgressIndicator(
                color: Colors.red,
              ),
            );
          }

          final workouts =
              snapshot.data!.docs;

          if (workouts.isEmpty) {
            return const Center(
              child: Text(
                "No workout history",
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),
            );
          }

          return ListView.builder(
            itemCount: workouts.length,
            itemBuilder: (context, index) {

              final data =
              workouts[index].data()
              as Map<String, dynamic>;

              final Timestamp? timestamp =
              data['timestamp'];

              final date =
              timestamp?.toDate();

              return Container(
                margin:
                const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                padding:
                const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color:
                  const Color(0xFF171717),
                  borderRadius:
                  BorderRadius.circular(
                      18),
                ),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [

                    Text(
                      data['exerciseName'],
                      style:
                      const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                        height: 5),

                    Text(
                      "${data['value']} ${data['trackingType']}",
                      style:
                      const TextStyle(
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(
                        height: 5),

                    Text(
                      "${(data['calories'] as num).toStringAsFixed(0)} kcal",
                      style:
                      const TextStyle(
                        color: Colors.red,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const Divider(),

                    Text(
                      date != null
                          ? "${date.day}/${date.month}/${date.year}"
                          : "Unknown Date"                      ,style:
                      const TextStyle(
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}