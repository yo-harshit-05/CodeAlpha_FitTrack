import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {
  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  final FirebaseAuth _auth =
      FirebaseAuth.instance;

  Future<void> logWorkout({
    required String exerciseName,
    required String category,
    required String trackingType,
    required int value,
    required double calories,
  }) async {
    final uid = _auth.currentUser!.uid;

    await _firestore
        .collection('users')
        .doc(uid)
        .collection('workouts')
        .add({
      'exerciseName': exerciseName,
      'category': category,
      'trackingType': trackingType,
      'value': value,
      'calories': calories,
      'timestamp': Timestamp.now(),
    });
  }
  Future<void> deleteWorkout(String workoutId) async {
    final uid = _auth.currentUser!.uid;

    await _firestore
        .collection('users')
        .doc(uid)
        .collection('workouts')
        .doc(workoutId)
        .delete();
  }
  Future<int> getTotalWorkouts() async {
    final uid = _auth.currentUser!.uid;

    final snapshot = await _firestore
        .collection('users')
        .doc(uid)
        .collection('workouts')
        .get();

    return snapshot.docs.length;
  }

  Future<double> getTotalCaloriesBurned() async {
    final uid = _auth.currentUser!.uid;

    final snapshot = await _firestore
        .collection('users')
        .doc(uid)
        .collection('workouts')
        .get();

    double totalCalories = 0;

    for (var doc in snapshot.docs) {
      totalCalories +=
          (doc['calories'] as num).toDouble();
    }

    return totalCalories;
  }
  Stream<QuerySnapshot> getTodayWorkouts() {
    final uid = _auth.currentUser!.uid;

    final now = DateTime.now();

    final startOfDay = DateTime(
      now.year,
      now.month,
      now.day,
    );

    return _firestore
        .collection('users')
        .doc(uid)
        .collection('workouts')
        .where(
      'timestamp',
      isGreaterThanOrEqualTo:
      Timestamp.fromDate(startOfDay),
    )
        .orderBy('timestamp', descending: true)
        .snapshots();
  }

  Future<double> getTodayCalories() async {
    final uid = _auth.currentUser!.uid;

    final now = DateTime.now();

    final startOfDay = DateTime(
      now.year,
      now.month,
      now.day,
    );

    final snapshot = await _firestore
        .collection('users')
        .doc(uid)
        .collection('workouts')
        .where(
      'timestamp',
      isGreaterThanOrEqualTo:
      Timestamp.fromDate(startOfDay),
    )
        .get();

    double totalCalories = 0;

    for (var doc in snapshot.docs) {
      totalCalories +=
          (doc['calories'] as num).toDouble();
    }

    return totalCalories;
  }
  Future<int> getCurrentStreak() async {
    final uid = _auth.currentUser!.uid;

    final snapshot = await _firestore
        .collection('users')
        .doc(uid)
        .collection('workouts')
        .orderBy('timestamp', descending: true)
        .get();

    if (snapshot.docs.isEmpty) return 0;

    final dates = snapshot.docs
        .map((doc) =>
        (doc['timestamp'] as Timestamp)
            .toDate())
        .toList();

    int streak = 1;

    for (int i = 0; i < dates.length - 1; i++) {
      final diff = dates[i]
          .difference(dates[i + 1])
          .inDays;

      if (diff == 1) {
        streak++;
      } else if (diff > 1) {
        break;
      }
    }

    return streak;
  }
  Future<double> getGoalProgress() async {
    final totalCalories =
    await getTotalCaloriesBurned();

    const monthlyGoal = 10000.0;

    return totalCalories / monthlyGoal;
  }
  Future<List<double>> getWeeklyCalories() async {
    final uid = _auth.currentUser!.uid;

    List<double> weekly = List.filled(7, 0);

    final now = DateTime.now();

    final startOfWeek = DateTime(
      now.year,
      now.month,
      now.day,
    ).subtract(
      Duration(days: now.weekday - 1),
    );

    final snapshot = await _firestore
        .collection('users')
        .doc(uid)
        .collection('workouts')
        .where(
      'timestamp',
      isGreaterThanOrEqualTo:
      Timestamp.fromDate(startOfWeek),
    )
        .get();

    for (var doc in snapshot.docs) {
      final data = doc.data();

      final date =
      (data['timestamp'] as Timestamp)
          .toDate();

      final index = date.weekday - 1;

      if (index >= 0 && index < 7) {
        weekly[index] +=
            (data['calories'] as num)
                .toDouble();
      }
    }

    return weekly;
  }
  Future<Map<String, int>>
  getWorkoutCategories() async {

    final uid = _auth.currentUser!.uid;

    final snapshot = await _firestore
        .collection('users')
        .doc(uid)
        .collection('workouts')
        .get();

    Map<String, int> categories = {};

    for (var doc in snapshot.docs) {

      final category =
          doc['category'] ?? 'Other';

      categories[category] =
          (categories[category] ?? 0) + 1;
    }

    return categories;
  }
  Future<void> increaseWaterIntake() async {

    final uid = _auth.currentUser!.uid;

    final today =
        DateTime.now()
            .toString()
            .split(" ")
            .first;

    final docRef = _firestore
        .collection('users')
        .doc(uid)
        .collection('diet')
        .doc(today);

    final doc = await docRef.get();

    int current = 0;

    if (doc.exists) {
      current =
          doc.data()?['waterIntake'] ?? 0;
    }

    if (current < 8) {
      await docRef.set(
        {
          'waterIntake': current + 1,
        },
        SetOptions(merge: true),
      );
    }
  }
  Stream<double> getTodayCaloriesStream() {
    return getTodayWorkouts().map((snapshot) {

      double total = 0;

      for (var doc in snapshot.docs) {
        total +=
            (doc['calories'] as num)
                .toDouble();
      }

      return total;
    });
  }
  Stream<DocumentSnapshot>
  getDietData() {

    final uid = _auth.currentUser!.uid;

    final today =
        DateTime.now()
            .toString()
            .split(" ")
            .first;

    return _firestore
        .collection('users')
        .doc(uid)
        .collection('diet')
        .doc(today)
        .snapshots();
  }
  Future<Map<String, dynamic>>
  getUserProfile() async {

    final uid = _auth.currentUser!.uid;

    final doc = await _firestore
        .collection('users')
        .doc(uid)
        .get();

    return doc.data() ?? {};
  }
  Future<int> getTodayWaterIntake() async {
    final uid = _auth.currentUser!.uid;

    final today =
        DateTime.now()
            .toString()
            .split(" ")
            .first;

    final doc = await _firestore
        .collection('users')
        .doc(uid)
        .collection('diet')
        .doc(today)
        .get();

    if (!doc.exists) return 0;

    return doc.data()?['waterIntake'] ?? 0;
  }
  Future<int> getTodayWorkoutCount() async {
    final uid = _auth.currentUser!.uid;

    final now = DateTime.now();

    final startOfDay = DateTime(
      now.year,
      now.month,
      now.day,
    );

    final snapshot = await _firestore
        .collection('users')
        .doc(uid)
        .collection('workouts')
        .where(
      'timestamp',
      isGreaterThanOrEqualTo:
      Timestamp.fromDate(startOfDay),
    )
        .get();

    return snapshot.docs.length;
  }
}