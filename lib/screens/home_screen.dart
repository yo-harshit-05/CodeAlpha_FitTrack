import 'package:flutter/material.dart';
import '../services/firestore_service.dart';
import 'workout_screen.dart';
import 'diet_screen.dart';
import 'package:fl_chart/fl_chart.dart';
import 'progress_screen.dart';
import 'notification_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  final FirestoreService firestoreService =
  FirestoreService();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
      const Color(0xFF0D0D0D),

      body: FutureBuilder(
        future: Future.wait([
          firestoreService.getTodayCalories(),
          firestoreService.getTodayWorkoutCount(),
          firestoreService.getTodayWaterIntake(),
          firestoreService.getUserProfile(),
        ]),

        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(
              child:
              CircularProgressIndicator(
                color: Colors.red,
              ),
            );
          }

          final todayCalories =
          snapshot.data![0] as double;

          final totalWorkouts =
          snapshot.data![1] as int;

          final waterIntake =
          snapshot.data![2] as int;

          final userData =
          snapshot.data![3]
          as Map<String, dynamic>;

          final name =
              userData["name"] ??
                  "Champion";

          final weight =
          (userData["weight"] ?? 70)
              .toDouble();

          final height =
          (userData["height"] ?? 170)
              .toDouble();

          final bmi =
              weight /
                  ((height / 100) *
                      (height / 100));
          const dailyGoal = 500.0;

          final progress =
          (todayCalories / dailyGoal)
              .clamp(0.0, 1.0);

          final progressPercent =
          (progress * 100).toInt();
          String bmiStatus;

          if (bmi < 18.5) {
            bmiStatus = "Underweight";
          } else if (bmi < 25) {
            bmiStatus = "Normal";
          } else if (bmi < 30) {
            bmiStatus = "Overweight";
          } else {
            bmiStatus = "Obese";
          }
          return SafeArea(
            child:
            SingleChildScrollView(
              padding:
              const EdgeInsets.all(
                  2),

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .start,

                children: [

                  // HEADER

                  SizedBox(
                    height: 330,

                    child: Stack(
                      children: [

                        // BACKGROUND IMAGE

                        Container(
                          height: 300,

                          decoration: BoxDecoration(
                            borderRadius:
                            BorderRadius.circular(0),

                            image: const DecorationImage(
                              image: AssetImage(
                                "assets/images/hero_home.png",
                              ),
                              fit: BoxFit.cover,
                              alignment: Alignment.centerRight,
                            ),
                          ),
                        ),

                        // DARK OVERLAY

                        Container(
                          height: 250,

                          decoration: BoxDecoration(
                            borderRadius:
                            BorderRadius.circular(0),

                            gradient:
                            LinearGradient(
                              begin:
                              Alignment.centerLeft,
                              end:
                              Alignment.centerRight,

                              colors: [
                                Colors.black
                                    .withOpacity(.85),
                                Colors.black
                                    .withOpacity(.2),
                              ],
                            ),
                          ),
                        ),

                        // LOGO + NOTIFICATION

                        Positioned(
                          top: 12,
                          left: 15,
                          right: 15,

                          child: Row(
                            children: [
                              Image.asset(
                                "assets/images/logo.png",
                                height: 30,
                              ),

                              const SizedBox(width: 5),

                              RichText(
                                text: const TextSpan(
                                  children: [

                                    TextSpan(
                                      text: "Fit",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 28,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    TextSpan(
                                      text: "Track",
                                      style: TextStyle(
                                        color: Colors.red,
                                        fontSize: 28,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const Spacer(),

                              IconButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                      const NotificationScreen(),
                                    ),
                                  );
                                },

                                icon: const Icon(
                                  Icons.notifications_none,
                                  color: Colors.white,
                                  size: 28,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // GREETING

                        Positioned(
                          left: 15,
                          top: 85,

                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,

                            children: [

                              const Text(
                                "Hello,👋",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),

                              const SizedBox(height: 4),

                              Text(
                                name,
                                style: const TextStyle(
                                  color: Colors.red,
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(
                                  height: 5),

                              const Text(
                                "Let's crush your goals today!",
                                style: TextStyle(
                                  color:
                                  Colors.white70,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // FLOATING GOAL CARD

                        Positioned(
                          left: 15,
                          right: 15,
                          bottom: 0,

                          child: Container(
                            height: 145,

                            padding:
                            const EdgeInsets.all(
                                18),

                            decoration: BoxDecoration(
                              borderRadius:
                              BorderRadius.circular(
                                  25),

                              color:
                              const Color(
                                  0xFF171717),

                              border: Border.all(
                                color: Colors.red
                                    .withOpacity(.3),
                              ),
                            ),

                            child: Row(
                              children: [

                                Expanded(
                                  flex: 2,

                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,

                                    mainAxisAlignment:
                                    MainAxisAlignment.center,

                                    children: [

                                      const Text(
                                        "TODAY'S GOAL",
                                        style: TextStyle(
                                          color: Colors.red,
                                          fontWeight:
                                          FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                      ),

                                      const SizedBox(height: 6),

                                      Text(
                                        "$progressPercent%",
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 24,
                                          fontWeight:
                                          FontWeight.bold,
                                        ),
                                      ),

                                      const Text(
                                        "Completed",
                                        style: TextStyle(
                                          color: Colors.white70,
                                          fontSize: 10,
                                        ),
                                      ),

                                      const SizedBox(height: 2),

                                      Text(
                                        "${todayCalories.toInt()} / 500 kcal",
                                        style: const TextStyle(
                                          color: Colors.white54,
                                          fontSize: 10,
                                        ),
                                      ),

                                      const SizedBox(height: 2),

                                      const Text(
                                        "🔥 Keep Going!",
                                        style: TextStyle(
                                          color: Colors.orange,
                                          fontSize: 10,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                SizedBox(
                                  width: 90,
                                  height: 90,

                                  child: Stack(
                                    alignment: Alignment.center,

                                    children: [

                                      SizedBox(
                                        width: 90,
                                        height: 90,

                                        child:
                                        CircularProgressIndicator(
                                          strokeWidth: 10,
                                          value: progress,
                                          backgroundColor:
                                          Colors.white12,
                                          color: Colors.red,
                                        ),
                                      ),

                                      const Icon(
                                        Icons.track_changes,
                                        color: Colors.red,
                                        size: 34,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            )
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 15),

                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                    ),

                    child: SizedBox(
                      height: 145,

                      child: Row(
                        children: [

                          Expanded(
                            child: premiumStatCard(
                              icon: Icons.local_fire_department,
                              iconColor: Colors.amber,
                              value: todayCalories.toInt().toString(),
                              unit: "kcal",
                              title: "Calories",
                            ),
                          ),

                          const SizedBox(width: 8),

                          Expanded(
                            child: premiumStatCard(
                              icon: Icons.fitness_center,
                              iconColor: Colors.red,
                              value: totalWorkouts.toString(),
                              unit: "min",
                              title: "Workout",
                            ),
                          ),

                          const SizedBox(width: 8),

                          Expanded(
                            child: premiumStatCard(
                              icon: Icons.water_drop,
                              iconColor: Colors.blue,
                              value: (waterIntake / 8).toStringAsFixed(1),
                              unit: "L",
                              title: "Water",
                            ),
                          ),

                          const SizedBox(width: 8),

                          Expanded(
                            child: premiumStatCard(
                              icon: Icons.shopping_bag,
                              iconColor: Colors.red,
                              value: bmi.toStringAsFixed(1),
                              unit: bmiStatus,
                              title: "BMI",
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),

                  const Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 15,
                    ),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "QUICK ACTIONS",
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                ),
                child: Row(
                    children: [

                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                const WorkoutScreen(),
                              ),
                            );
                          },

                          child: quickActionCard(
                            Icons.fitness_center,
                            Colors.red,
                            "Start Workout",
                          ),
                        ),
                      ),

                      const SizedBox(width: 10),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                const DietScreen(),
                              ),
                            );
                          },

                          child: quickActionCard(
                            Icons.water_drop,
                            Colors.blue,
                            "Add Water",
                          ),
                        ),
                      ),
                    ],
                  ),
              ),
                  const SizedBox(height: 15),
                  const SizedBox(height: 25),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                ),
                child: Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [

                    const Text(
                      "WEEKLY OVERVIEW",
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                            const ProgressScreen(),
                          ),
                        );
                      },

                      child: const Text(
                        "View More",
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                    ),
                  ),

                  const SizedBox(height: 15),

                  FutureBuilder<List<double>>(
                    future: firestoreService.getWeeklyCalories(),

                    builder: (context, snapshot) {

                      if (!snapshot.hasData) {
                        return const Center(
                          child: CircularProgressIndicator(
                            color: Colors.red,
                          ),
                        );
                      }

                      final weekly = snapshot.data!;

                      final highestCalories =
                      weekly.reduce(
                            (a, b) => a > b ? a : b,
                      );
                      return Container(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 15,
                        ),

                        padding: const EdgeInsets.all(20),

                        decoration: BoxDecoration(
                          color: const Color(0xFF171717),
                          borderRadius:
                          BorderRadius.circular(25),
                        ),

                        child: SizedBox(
                          height: 220,

                          child: BarChart(
                          BarChartData(
                          alignment:
                          BarChartAlignment.spaceAround,

                          maxY: 600,

                          borderData:
                          FlBorderData(show: false),

                          gridData: FlGridData(
                            show: true,
                            drawVerticalLine: false,
                          ),

                          titlesData: FlTitlesData(
                            topTitles: const AxisTitles(
                              sideTitles:
                              SideTitles(showTitles: false),
                            ),

                            rightTitles: const AxisTitles(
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
                            leftTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                reservedSize: 35,

                                getTitlesWidget: (value, meta) {

                                  if (value == 0) {
                                    return const Text(
                                      "0",
                                      style: TextStyle(
                                        color: Colors.grey,
                                        fontSize: 10,
                                      ),
                                    );
                                  }

                                  if (value == 200) {
                                    return const Text(
                                      "200",
                                      style: TextStyle(
                                        color: Colors.grey,
                                        fontSize: 10,
                                      ),
                                    );
                                  }

                                  if (value == 400) {
                                    return const Text(
                                      "400",
                                      style: TextStyle(
                                        color: Colors.grey,
                                        fontSize: 10,
                                      ),
                                    );
                                  }

                                  if (value == 600) {
                                    return const Text(
                                      "600",
                                      style: TextStyle(
                                        color: Colors.grey,
                                        fontSize: 10,
                                      ),
                                    );
                                  }

                                  return const SizedBox();
                                },
                              ),
                            ),
                          ),

                          barGroups: List.generate(
                            weekly.length,
                                (index) {

                              return BarChartGroupData(
                                x: index,

                                barRods: [

                                  BarChartRodData(
                                    toY: weekly[index],

                                    width: 18,

                                    borderRadius:
                                    BorderRadius.circular(4),

                                    gradient:
                                    LinearGradient(
                                      begin:
                                      Alignment.topCenter,
                                      end:
                                      Alignment.bottomCenter,

                                      colors:
                                      weekly[index] == highestCalories &&
                                          highestCalories > 0
                                          ? [
                                        Colors.amber,
                                        Colors.orange,
                                      ]
                                          : [
                                        Colors.red,
                                        const Color(0xFF7A0000),
                                      ],
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 15),

                  Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 15,
                    ),

                    height: 100,

                    decoration: BoxDecoration(
                      borderRadius:
                      BorderRadius.circular(20),

                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF2B0000),
                          Colors.black,
                        ],
                      ),
                    ),

                    child: Padding(
                      padding: const EdgeInsets.all(20),

                      child: Row(
                        children: [

                          const Icon(
                            Icons.emoji_events,
                            color: Colors.red,
                            size: 40,
                          ),

                          const SizedBox(width: 15),

                          Expanded(
                            child: RichText(
                              text: const TextSpan(
                                children: [

                                  TextSpan(
                                    text:
                                    "Discipline today,\n",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight:
                                      FontWeight.bold,
                                    ),
                                  ),

                                  TextSpan(
                                    text:
                                    "strength tomorrow.",
                                    style: TextStyle(
                                      color: Colors.red,
                                      fontSize: 20,
                                      fontWeight:
                                      FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],

              ),
            ),
          );
        },
      ),

    );
  }


  Widget premiumStatCard({
    required IconData icon,
    required Color iconColor,
    required String value,
    required String unit,
    required String title,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 10,
        horizontal: 6,
      ),

      decoration: BoxDecoration(
        color: const Color(0xFF111111),
        borderRadius: BorderRadius.circular(12),

        border: Border.all(
          color: Colors.white10,
        ),
      ),

      child: Column(
        mainAxisAlignment:
        MainAxisAlignment.spaceBetween,

        children: [

          Container(
            width: 42,
            height: 42,

            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: iconColor.withOpacity(.12),

              border: Border.all(
                color: iconColor.withOpacity(.4),
              ),
            ),

            child: Icon(
              icon,
              color: iconColor,
              size: 22,
            ),
          ),

          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
            ),
          ),

          Text(
            value,
            style: TextStyle(
              color: iconColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          Text(
            unit,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: unit == "Normal"
                  ? Colors.green
                  : Colors.white70,
              fontSize: 11,
            ),
          ),

          Container(
            height: 12,
            width: double.infinity,

            decoration: BoxDecoration(
              borderRadius:
              BorderRadius.circular(20),
            ),

            child: CustomPaint(
              painter:
              _WavePainter(iconColor),
            ),
          ),
        ],
      ),
    );
  }
  Widget bmiCard(
      String bmi,
      String status,
      ) {
    return Container(
      height: 170,
      decoration: BoxDecoration(
        color: const Color(0xFF171717),
        borderRadius:
        BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment:
        MainAxisAlignment.center,
        children: [

        Container(
        height: 50,
        width: 50,

        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.purple.withOpacity(.12),
          border: Border.all(
            color: Colors.purple.withOpacity(.4),
          ),
        ),

        child: const Icon(
          Icons.monitor_weight,
          color: Colors.purple,
          size: 32,
        ),
      ),

          const SizedBox(height: 10),

          Text(
            bmi,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          Text(
            status,
            style: TextStyle(
              color: status == "Normal"
                  ? Colors.green
                  : Colors.orange,
            ),
          ),
        ],
      ),
    );
  }
  Widget quickActionCard(
      IconData icon,
      Color color,
      String title,
      ) {
    return Container(
      height: 90,

      padding: const EdgeInsets.all(8),

      decoration: BoxDecoration(
        color: const Color(0xFF171717),
        borderRadius:
        BorderRadius.circular(20),
      ),

      child: Row(
        children: [

          Container(
            height: 40,
            width: 40,

            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withOpacity(.15),
            ),

            child: Icon(
              icon,
              color: color,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              mainAxisAlignment:
              MainAxisAlignment.center,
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
                  title ==
                      "Start Workout"
                      ? "Track your exercise"
                      : "Log your intake",

                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 9,
                  ),
                ),
              ],
            ),
          ),

          const Icon(
            Icons.chevron_right,
            color: Colors.white54,
          ),
        ],
      ),
    );
  }
}class _WavePainter extends CustomPainter {
  final Color color;

  _WavePainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final path = Path();

    path.moveTo(0, size.height / 2);

    path.quadraticBezierTo(
      size.width * .15,
      0,
      size.width * .3,
      size.height / 2,
    );

    path.quadraticBezierTo(
      size.width * .45,
      size.height,
      size.width * .6,
      size.height / 2,
    );

    path.quadraticBezierTo(
      size.width * .8,
      0,
      size.width,
      size.height / 2,
    );

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}