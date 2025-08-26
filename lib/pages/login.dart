import 'package:flutter/material.dart';
import 'package:learn_app/Password%20Forgot/forgot_password.dart';
import 'package:learn_app/Services/authentication.dart';
import 'package:learn_app/Widget/button.dart';
import 'package:learn_app/Widget/text_field.dart';
import 'package:learn_app/pages/Login%20With%20Google/google_auth.dart';
import 'package:learn_app/pages/home_screen.dart';
import 'package:learn_app/pages/signup.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<Login> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isLoading = false;

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  // Login function with AlertDialog for messages
  void loginUser() async {
    setState(() {
      isLoading = true;
    });

    String res = await AuthMethod().loginUser(
      email: emailController.text,
      password: passwordController.text,
    );

    setState(() {
      isLoading = false;
    });

    if (res == "success") {
      // Show success alert box
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text(
            "Login Successful",
            style: TextStyle(color: Colors.white),
          ),
          content: const Text("You have successfully Logged in!",
              style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.black,
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close alert box
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => const HomeScreen()),
                );
              },
              child: const Text("OK"),
            ),
          ],
        ),
      );
    } else {
      // Show error alert box
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title:
              const Text("Login Failed", style: TextStyle(color: Colors.white)),
          content: Text(res, style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.black,
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("OK"),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 60,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: const Text(
          "Log In",
          style: TextStyle(
              fontSize: 30, color: Colors.yellow, fontWeight: FontWeight.bold),
        ),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        )),
        backgroundColor: Colors.black,
      ),
      backgroundColor: const Color.fromARGB(255, 19, 19, 19),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(6.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: 40,
                ),
                TextFieldInput(
                  icon: Icons.mail_sharp,
                  textEditingController: emailController,
                  hintText: 'Enter your email',
                  textInputType: TextInputType.text,
                ),
                TextFieldInput(
                  icon: Icons.password,
                  textEditingController: passwordController,
                  hintText: 'Enter password',
                  textInputType: TextInputType.text,
                  isPass: true,
                ),
                const ForgotPassword(),
                MyButtons(
                  onTap: loginUser,
                  text: isLoading ? "Logging In..." : "Log In",
                ),
                const SizedBox(height: 10),
                const Text(
                  "Or Login Using",
                  style: TextStyle(fontSize: 20, color: Colors.yellow),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: ElevatedButton(
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.white),
                    onPressed: () async {
                      await FirebaseServices().signInWithGoogle();
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HomeScreen(),
                        ),
                      );
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Image.asset(
                            "assets/images/google.png",
                            height: 35,
                          ),
                          // child: Image.network(
                          //   "https://ouch-cdn2.icons8.com/VGHyfDgzIiyEwg3RIll1nYupfj653vnEPRLr0AeoJ8g/rs:fit:456:456/czM6Ly9pY29uczgu/b3VjaC1wcm9kLmFz/c2V0cy9wbmcvODg2/LzRjNzU2YThjLTQx/MjgtNGZlZS04MDNl/LTAwMTM0YzEwOTMy/Ny5wbmc.png",
                          //   height: 35,
                          // ),
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          "Google",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            color: Colors.black,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Don't have an account? ",
                        style: TextStyle(color: Colors.white),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => const SignupScreen(),
                            ),
                          );
                        },
                        child: const Text(
                          "SignUp",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.yellow),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
