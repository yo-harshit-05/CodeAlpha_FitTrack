import 'package:flutter/material.dart';
import '../../services/auth_service.dart';
import '../../navigation/main_navigation_screen.dart';
import 'signup_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'complete_profile_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {

  final emailController =
  TextEditingController();

  final passwordController =
  TextEditingController();

  bool obscurePassword = true;
  bool isLoading = false;

  final AuthService authService =
  AuthService();

  Future<void> login() async {
    try {
      setState(() {
        isLoading = true;
      });
      if (emailController.text
          .trim()
          .isEmpty) {

        ScaffoldMessenger.of(context)
            .showSnackBar(
          const SnackBar(
            content:
            Text("Enter email"),
          ),
        );
        return;
      }

      if (passwordController.text
          .trim()
          .isEmpty) {

        ScaffoldMessenger.of(context)
            .showSnackBar(
          const SnackBar(
            content:
            Text("Enter password"),
          ),
        );
        return;
      }
      await authService.login(
        email: emailController.text.trim(),
        password:
        passwordController.text.trim(),
      );

      final uid =
          FirebaseAuth.instance.currentUser!.uid;

      final doc =
      await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .get();

      bool profileComplete = false;

      if (doc.exists) {
        final data =
        doc.data() as Map<String, dynamic>;

        profileComplete =
            (data['name'] ?? '')
                .toString()
                .isNotEmpty &&
                (data['age'] ?? 0) > 0 &&
                (data['weight'] ?? 0) > 0 &&
                (data['height'] ?? 0) > 0 &&
                (data['fitnessLevel'] ?? '')
                    .toString()
                    .isNotEmpty &&
                (data['fitnessGoal'] ?? '')
                    .toString()
                    .isNotEmpty;
      }

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => profileComplete
                ? const MainNavigationScreen()
                : const CompleteProfileScreen(),
          ),
        );
      }

    } catch (e) {

      String message =
          "Login failed";

      if (e.toString().contains(
          "wrong-password")) {

        message =
        "❌ Incorrect password";

      } else if (e.toString().contains(
          "user-not-found")) {

        message =
        "❌ Account not found";

      } else if (e.toString().contains(
          "invalid-email")) {

        message =
        "❌ Invalid email address";

      } else if (e.toString().contains(
          "invalid-credential")) {

        message =
        "❌ Email or password is incorrect";
      }

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text(message),
        ),
      );
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
      const Color(0xFF0D0D0D),

      body: Stack(
        children: [

          /// HERO IMAGE

          SizedBox(
            height:
            MediaQuery.of(context)
                .size
                .height *
                0.55,

            width: double.infinity,

            child: Image.asset(
              "assets/images/workout_hero_login.png",
              fit: BoxFit.cover,
            ),
          ),

          /// DARK OVERLAY

          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin:
                Alignment.topCenter,
                end:
                Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black
                      .withOpacity(0.95),
                ],
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [

                  const SizedBox(
                    height: 260,
                  ),

                  /// FITTRACK LOGO

                  const Text(
                    "FIT",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 46,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const Text(
                    "TRACK",
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 46,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const Text(
                    "Train Like A Beast",
                    style: TextStyle(
                      color:
                      Colors.white70,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(
                    height: 25,
                  ),

                  Container(
                    margin:
                    const EdgeInsets
                        .symmetric(
                      horizontal: 20,
                    ),

                    padding:
                    const EdgeInsets
                        .all(20),

                    decoration:
                    BoxDecoration(
                      color:
                      const Color(
                        0xFF171717,
                      ),

                      borderRadius:
                      BorderRadius
                          .circular(
                          25),

                      border: Border.all(
                        color: Colors.red
                            .withOpacity(
                            0.25),
                      ),
                    ),

                    child: Column(
                      children: [

                        const Align(
                          alignment:
                          Alignment
                              .centerLeft,
                          child: Text(
                            "Welcome Back",
                            style:
                            TextStyle(
                              color: Colors
                                  .white,
                              fontSize:
                              26,
                              fontWeight:
                              FontWeight
                                  .bold,
                            ),
                          ),
                        ),

                        const SizedBox(
                          height: 20,
                        ),

                        TextField(
                          controller:
                          emailController,

                          style:
                          const TextStyle(
                            color:
                            Colors
                                .white,
                          ),

                          decoration:
                          InputDecoration(
                            prefixIcon:
                            const Icon(
                              Icons.email,
                              color: Colors
                                  .grey,
                            ),

                            hintText:
                            "Email",

                            filled: true,

                            fillColor:
                            Colors
                                .black,

                            border:
                            OutlineInputBorder(
                              borderRadius:
                              BorderRadius.circular(
                                  15),
                            ),
                          ),
                        ),

                        const SizedBox(
                          height: 15,
                        ),

                        TextField(
                          controller:
                          passwordController,

                          obscureText:
                          obscurePassword,

                          style:
                          const TextStyle(
                            color:
                            Colors
                                .white,
                          ),

                          decoration:
                          InputDecoration(
                            prefixIcon:
                            const Icon(
                              Icons.lock,
                              color: Colors
                                  .grey,
                            ),

                            suffixIcon:
                            IconButton(
                              icon: Icon(
                                obscurePassword
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                              ),
                              onPressed:
                                  () {
                                setState(
                                        () {
                                      obscurePassword =
                                      !obscurePassword;
                                    });
                              },
                            ),

                            hintText:
                            "Password",

                            filled: true,

                            fillColor:
                            Colors
                                .black,

                            border:
                            OutlineInputBorder(
                              borderRadius:
                              BorderRadius.circular(
                                  15),
                            ),
                          ),
                        ),

                        const SizedBox(
                          height: 25,
                        ),

                        SizedBox(
                          width:
                          double.infinity,
                          height: 55,

                          child:
                          ElevatedButton(
                            onPressed:
                            isLoading
                                ? null
                                : login,

                            style:
                            ElevatedButton.styleFrom(
                              backgroundColor:
                              Colors
                                  .red,

                              shape:
                              RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius.circular(
                                    15),
                              ),
                            ),

                            child:
                            isLoading
                                ? const CircularProgressIndicator(
                              color:
                              Colors.white,
                            )
                                : const Text(
                              "LOGIN",
                              style:
                              TextStyle(
                                fontSize:
                                18,
                                fontWeight:
                                FontWeight.bold,
                                color:
                                Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment
                        .center,

                    children: [

                      const Text(
                        "Don't have an account?",
                        style:
                        TextStyle(
                          color:
                          Colors.grey,
                        ),
                      ),

                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                              const SignupScreen(),
                            ),
                          );
                        },

                        child: const Text(
                          "SIGN UP",
                          style:
                          TextStyle(
                            color:
                            Colors.red,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(
                    height: 30,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}