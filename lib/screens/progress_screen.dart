import 'package:flutter/material.dart';
import '../services/firestore_service.dart';
import 'package:fl_chart/fl_chart.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() =>
      _ProgressScreenState();
}

class _ProgressScreenState
    extends State<ProgressScreen> {

  final FirestoreService firestoreService =
  FirestoreService();
  int refreshKey = 0;


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),

      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: Row(
          children: [

            Image.asset(
              "assets/images/logo.png",
              height: 32,
            ),

            const SizedBox(width: 10),

            RichText(
              text: const TextSpan(
                children: [

                  TextSpan(
                    text: "Progress ",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  TextSpan(
                    text: "Analytics",
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      body: FutureBuilder(
        key: ValueKey(refreshKey),
        future: Future.wait([
          firestoreService.getTotalWorkouts(),
          firestoreService.getTotalCaloriesBurned(),
          firestoreService.getTodayCalories(),
          firestoreService.getCurrentStreak(),
          firestoreService.getGoalProgress(),
          firestoreService.getWeeklyCalories(),
          firestoreService.getWorkoutCategories(),
        ]),
        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(
                color: Colors.red,
              ),
            );
          }
          final totalWorkouts =
          snapshot.data![0] as int;

          final totalCalories =
          snapshot.data![1] as double;

          final todayCalories =
          snapshot.data![2] as double;

          final streak =
          snapshot.data![3] as int;

          final progress =
          snapshot.data![4] as double;

          final weeklyCalories =
          snapshot.data![5] as List<double>;

          final categories =
          snapshot.data![6] as Map<String, int>;

          final totalCategoryWorkouts =
          categories.values.fold(
            0,
                (sum, item) => sum + item,
          );
          final fitnessScore =
          ((totalCalories ~/ 10) +
              (totalWorkouts * 10));
          String insight;

          if (todayCalories >= 300) {
            insight =
            "Amazing workout today! Keep it up 🔥";
          } else if (todayCalories >= 100) {
            insight =
            "Good progress today 💪";
          } else {
            insight =
            "Complete one more workout today 🎯";
          }
          return SingleChildScrollView(
            padding:
            const EdgeInsets.all(16),

            child: Column(
              children: [

                // FITNESS SCORE CARD

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28),

                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF3A0000),
                        Color(0xFF1A0000),
                        Colors.black,
                      ],
                    ),
                  ),

                  child: Row(
                    children: [

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,

                          children: [

                            const Text(
                              "Fitness Score",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 16,
                              ),
                            ),

                            const SizedBox(height: 12),

                            Text(
                              fitnessScore.toString(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 46,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 10),

                            Container(
                              padding:
                              const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),

                              decoration: BoxDecoration(
                                color: Colors.red
                                    .withOpacity(0.15),
                                borderRadius:
                                BorderRadius.circular(20),
                              ),

                              child: const Text(
                                "⭐ Excellent",
                                style: TextStyle(
                                  color: Colors.orange,
                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(
                        height: 110,
                        width: 110,

                        child: Stack(
                          alignment: Alignment.center,

                          children: [

                            SizedBox(
                              height: 110,
                              width: 110,

                              child:
                              CircularProgressIndicator(
                                value: progress > 1
                                    ? 1
                                    : progress,
                                strokeWidth: 10,
                                backgroundColor:
                                Colors.white12,
                                color: Colors.red,
                              ),
                            ),

                            Column(
                              mainAxisAlignment:
                              MainAxisAlignment.center,

                              children: [

                                Text(
                                  "${(progress * 100).toStringAsFixed(0)}%",
                                  style:
                                  const TextStyle(
                                    color: Colors.white,
                                    fontSize: 26,
                                    fontWeight:
                                    FontWeight.bold,
                                  ),
                                ),

                                const Text(
                                  "Goal",
                                  style: TextStyle(
                                    color:
                                    Colors.white70,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 15),

                Row(
                  children: [

                    Expanded(
                      child: statCard(
                        Icons.local_fire_department,
                        Colors.orange,
                        "Calories",
                        totalCalories
                            .toStringAsFixed(0),
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: statCard(
                        Icons.fitness_center,
                        Colors.red,
                        "Workouts",
                        totalWorkouts.toString(),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                Row(
                  children: [

                    Expanded(
                      child: statCard(
                        Icons.today,
                        Colors.blue,
                        "Today",
                        todayCalories
                            .toStringAsFixed(0),
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: statCard(
                        Icons.emoji_events,
                        Colors.purple,
                        "Streak",
                        "$streak",
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                Container(
                  width: double.infinity,
                  padding:
                  const EdgeInsets.all(20),

                  decoration: BoxDecoration(
                    color:
                    const Color(0xFF171717),
                    borderRadius:
                    BorderRadius.circular(
                        20),
                  ),

                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment
                        .start,
                    children: [

                      const Text(
                        "Goal Progress",
                        style: TextStyle(
                          color:
                          Colors.white,
                          fontSize: 18,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      const SizedBox(
                          height: 15),

                      ClipRRect(
                        borderRadius:
                        BorderRadius
                            .circular(
                            20),
                        child:
                        LinearProgressIndicator(
                          value: progress > 1
                              ? 1
                              : progress,
                          minHeight: 12,
                          backgroundColor:
                          Colors.white12,
                          color: Colors.red,
                        ),
                      ),

                      const SizedBox(
                          height: 12),

                      Text(
                        "${(progress * 100).toStringAsFixed(0)}% Completed",
                        style:
                        const TextStyle(
                          color:
                          Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                Container(
                  padding:
                  const EdgeInsets.all(20),

                  decoration: BoxDecoration(
                    color:
                    const Color(0xFF171717),
                    borderRadius:
                    BorderRadius.circular(25),
                  ),

                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      const Text(
                        "Calories Burned",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 5),

                      const Text(
                        "Last 7 Days",
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),

                      const SizedBox(height: 25),

                      SizedBox(
                        height: 220,
                        child: BarChart(
                          BarChartData(
                            alignment:
                            BarChartAlignment.spaceAround,

                            maxY: weeklyCalories.isEmpty
                                ? 100
                                : weeklyCalories.reduce(
                                  (a, b) => a > b ? a : b,
                            ) +
                                100,

                            borderData:
                            FlBorderData(show: false),

                            gridData: FlGridData(
                              show: true,
                              drawVerticalLine: false,
                            ),

                            titlesData: FlTitlesData(
                              leftTitles: const AxisTitles(
                                sideTitles:
                                SideTitles(showTitles: false),
                              ),

                              rightTitles: const AxisTitles(
                                sideTitles:
                                SideTitles(showTitles: false),
                              ),

                              topTitles: const AxisTitles(
                                sideTitles:
                                SideTitles(showTitles: false),
                              ),

                              bottomTitles: AxisTitles(
                                sideTitles: SideTitles(
                                  showTitles: true,

                                  getTitlesWidget:
                                      (value, meta) {

                                    const days = [
                                      "Mon",
                                      "Tue",
                                      "Wed",
                                      "Thu",
                                      "Fri",
                                      "Sat",
                                      "Sun"
                                    ];

                                    return Text(
                                      days[value.toInt()],
                                      style: const TextStyle(
                                        color: Colors.white70,
                                        fontSize: 10,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),

                            barGroups: List.generate(
                              weeklyCalories.length,
                                  (index) {

                                return BarChartGroupData(
                                  x: index,

                                  barRods: [

                                    BarChartRodData(
                                      toY: weeklyCalories[index],

                                      width: 18,

                                      borderRadius:
                                      BorderRadius.circular(4),

                                      color: weeklyCalories[index] ==
                                          weeklyCalories.reduce(
                                                (a, b) => a > b ? a : b,
                                          )
                                          ? Colors.amber
                                          : Colors.red,
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                Container(
                  padding: const EdgeInsets.all(20),

                  decoration: BoxDecoration(
                    color: const Color(0xFF171717),
                    borderRadius: BorderRadius.circular(25),
                  ),

                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      const Text(
                        "Workout Summary",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 20),

                      Row(
                        children: [

                          SizedBox(
                            height: 140,
                            width: 140,

                            child: Stack(
                              alignment: Alignment.center,

                              children: [

                                PieChart(
                                  PieChartData(
                                    centerSpaceRadius: 50,

                                    sectionsSpace: 3,

                                    sections: categories.entries
                                        .map((entry) {

                                      final percentage =
                                      totalCategoryWorkouts == 0
                                          ? 0.0
                                          : (entry.value /
                                          totalCategoryWorkouts) *
                                          100;

                                      Color sectionColor;

                                      switch (entry.key) {

                                        case "Strength":
                                          sectionColor =
                                              Colors.red;
                                          break;

                                        case "Cardio":
                                          sectionColor =
                                              Colors.orange;
                                          break;

                                        case "Yoga":
                                          sectionColor =
                                              Colors.green;
                                          break;

                                        case "Core":
                                          sectionColor =
                                              Colors.blue;
                                          break;

                                        default:
                                          sectionColor =
                                              Colors.purple;
                                      }

                                      return PieChartSectionData(
                                        value: percentage,
                                        color: sectionColor,
                                        radius: 8,
                                        title: "",
                                      );
                                    }).toList(),
                                  ),
                                ),

                                Column(
                                  mainAxisSize:
                                  MainAxisSize.min,
                                  children: [

                                    Text(
                                      totalWorkouts.toString(),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 28,
                                        fontWeight:
                                        FontWeight.bold,
                                      ),
                                    ),

                                    const Text(
                                      "Workouts",
                                      style: TextStyle(
                                        color: Colors.grey,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(width: 20),

                          Expanded(
                            child: Column(
                              children: [

                                ...categories.entries.map((entry) {

                                  final total =
                                  categories.values.fold(
                                    0,
                                        (a, b) => a + b,
                                  );

                                  final percentage =
                                  total == 0
                                      ? 0
                                      : ((entry.value / total) * 100)
                                      .round();

                                  return summaryItem(
                                    getCategoryColor(entry.key),
                                    entry.key,
                                    "$percentage%",
                                  );
                                }),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                Container(
                  padding: const EdgeInsets.all(20),

                  decoration: BoxDecoration(
                    color: const Color(0xFF171717),
                    borderRadius: BorderRadius.circular(25),
                  ),

                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      const Text(
                        "Insights",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 15),

                      insightCard(
                        Icons.trending_up,
                        Colors.green,
                        "Great Job!",
                       insight ,
                      ),

                      const SizedBox(height: 12),

                      insightCard(
                        Icons.fitness_center,
                        Colors.blue,
                        "Workout Progress",
                        "$totalWorkouts workouts completed.",
                      ),

                      const SizedBox(height: 12),

                      insightCard(
                        Icons.flag,
                        Colors.orange,
                        "Goal Progress",
                        "${(100 - (progress * 100))
                            .clamp(0, 100)
                            .toStringAsFixed(0)}% left to reach goal",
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

  Widget statCard(
      IconData icon,
      Color color,
      String title,
      String value,
      ) {
    return Container(
      height: 135,

      decoration: BoxDecoration(
        color: const Color(0xFF151515),
        borderRadius:
        BorderRadius.circular(24),
      ),

      child: Column(
        mainAxisAlignment:
        MainAxisAlignment.center,

        children: [

          Icon(
            icon,
            color: color,
            size: 32,
          ),

          const SizedBox(height: 10),

          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight:
              FontWeight.bold,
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
      ),
    );
  }
  Widget dayBar(
      String day,
      double value,
      ) {

    final double height =
    value <= 0
        ? 20.0
        : (value / 5)
        .clamp(
      20.0,
      130.0,
    )
        .toDouble();

    return Column(
      children: [

        Container(
          width: 22,
          height: height,

          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius:
            BorderRadius.circular(
                10),
          ),
        ),

        const SizedBox(height: 8),

        Text(
          day,
          style: const TextStyle(
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
  Color getCategoryColor(
      String category,
      ) {

    switch (
    category.toLowerCase()) {

      case "strength":
        return Colors.red;

      case "cardio":
        return Colors.orange;

      case "core":
        return Colors.blue;

      case "flexibility":
        return Colors.purple;

      default:
        return Colors.green;
    }
  }
  Widget summaryItem(
      Color color,
      String title,
      String value,
      ) {
    return Padding(
      padding:
      const EdgeInsets.symmetric(
          vertical: 6),

      child: Row(
        children: [

          CircleAvatar(
            radius: 6,
            backgroundColor: color,
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
              ),
            ),
          ),

          Text(
            value,
            style: const TextStyle(
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  Widget insightCard(
      IconData icon,
      Color color,
      String title,
      String subtitle,
      ) {
    return Container(
      padding:
      const EdgeInsets.all(15),

      decoration: BoxDecoration(
        color: Colors.black26,
        borderRadius:
        BorderRadius.circular(18),
      ),

      child: Row(
        children: [

          CircleAvatar(
            radius: 24,
            backgroundColor:
            color.withOpacity(0.2),

            child: Icon(
              icon,
              color: color,
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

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