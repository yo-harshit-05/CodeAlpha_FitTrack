import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'get_started_screen.dart';
import 'complete_profile_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() =>
      _SignupScreenState();
}

class _SignupScreenState
    extends State<SignupScreen> {

  final nameController =
  TextEditingController();

  final emailController =
  TextEditingController();

  final passwordController =
  TextEditingController();

  final confirmPasswordController =
  TextEditingController();

  bool obscurePassword = true;
  bool obscureConfirmPassword = true;
  bool isLoading = false;

  Future<void> signup() async {
    try {

      if (passwordController.text !=
          confirmPasswordController.text) {

        ScaffoldMessenger.of(context)
            .showSnackBar(
          const SnackBar(
            content:
            Text("Passwords do not match"),
          ),
        );

        return;
      }
      if (nameController.text.trim().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Enter your name"),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      if (emailController.text.trim().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Enter your email"),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      if (passwordController.text.trim().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Enter password"),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      if (confirmPasswordController.text.trim().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Confirm your password"),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      if (passwordController.text.length < 6) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              "Password must be at least 6 characters",
            ),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      setState(() {
        isLoading = true;
      });

      await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
        email: emailController.text.trim(),
        password:
        passwordController.text.trim(),
      );

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) =>
            const GetStartedScreen(),
          ),
        );
      }

    } catch (e) {

      String message =
          "Signup failed";

      if (e.toString().contains(
          "email-already-in-use")) {

        message =
        "❌ Email already registered";

      } else if (e.toString().contains(
          "invalid-email")) {

        message =
        "❌ Invalid email address";

      } else if (e.toString().contains(
          "weak-password")) {

        message =
        "❌ Password is too weak";

      }

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text(message),
        ),
      );
    } finally {

      setState(() {
        isLoading = false;
      });
    }
  }

  Widget buildField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool obscure = false,
    VoidCallback? toggle,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,

      style: const TextStyle(
        color: Colors.white,
      ),

      decoration: InputDecoration(
        prefixIcon: Icon(
          icon,
          color: Colors.grey,
        ),

        suffixIcon: toggle != null
            ? IconButton(
          onPressed: toggle,
          icon: Icon(
            obscure
                ? Icons.visibility_off
                : Icons.visibility,
            color: Colors.grey,
          ),
        )
            : null,

        hintText: hint,

        hintStyle: const TextStyle(
          color: Colors.grey,
        ),

        filled: true,
        fillColor: Colors.black,

        border: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(15),
        ),
      ),
    );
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
                0.45,

            width: double.infinity,

            child: Image.asset(
              "assets/images/workout_hero_signup.png",
              fit: BoxFit.cover,
            ),
          ),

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
                    height: 170,
                  ),

                  const Text(
                    "CREATE",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 40,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const Text(
                    "ACCOUNT",
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 40,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    "Start your fitness journey today",
                    style: TextStyle(
                      color:
                      Colors.white70,
                    ),
                  ),

                  const SizedBox(height: 25),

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

                        buildField(
                          controller:
                          nameController,
                          hint:
                          "Full Name",
                          icon:
                          Icons.person,
                        ),

                        const SizedBox(
                            height: 15),

                        buildField(
                          controller:
                          emailController,
                          hint: "Email",
                          icon:
                          Icons.email,
                        ),

                        const SizedBox(
                            height: 15),

                        buildField(
                          controller:
                          passwordController,
                          hint:
                          "Password",
                          icon:
                          Icons.lock,
                          obscure:
                          obscurePassword,
                          toggle: () {
                            setState(() {
                              obscurePassword =
                              !obscurePassword;
                            });
                          },
                        ),

                        const SizedBox(
                            height: 15),

                        buildField(
                          controller:
                          confirmPasswordController,
                          hint:
                          "Confirm Password",
                          icon:
                          Icons.lock,
                          obscure:
                          obscureConfirmPassword,
                          toggle: () {
                            setState(() {
                              obscureConfirmPassword =
                              !obscureConfirmPassword;
                            });
                          },
                        ),

                        const SizedBox(
                            height: 25),

                        SizedBox(
                          width:
                          double.infinity,
                          height: 55,

                          child:
                          ElevatedButton(
                            onPressed:
                            isLoading
                                ? null
                                : signup,

                            style:
                            ElevatedButton.styleFrom(
                              backgroundColor:
                              Colors.red,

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
                              "SIGN UP",
                              style:
                              TextStyle(
                                color:
                                Colors.white,
                                fontSize:
                                18,
                                fontWeight:
                                FontWeight.bold,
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
                        "Already have an account?",
                        style:
                        TextStyle(
                          color:
                          Colors.grey,
                        ),
                      ),

                      TextButton(
                        onPressed: () {
                          Navigator.pop(
                              context);
                        },

                        child: const Text(
                          "LOGIN",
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
                    height: 20,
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