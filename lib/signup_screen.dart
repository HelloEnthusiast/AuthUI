import 'package:flutter/material.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const SizedBox(height: 20),
              const Text(
                "Create an account",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              const Text(
                "Connect with your friends today!",
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 30),

              _simpleInput("Enter Your Username"),
              const SizedBox(height: 15),
              _simpleInput("Enter Your Email"),
              const SizedBox(height: 15),
              _simpleInput("Enter Your Phone Number"),
              const SizedBox(height: 15),
              _simpleInput("Enter Your Password", isPass: true),

              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[800],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    "Sign Up",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 25),
              const Text("Or With"),
              const SizedBox(height: 20),

              _socialTile("Signup with Facebook", Colors.blue),
              const SizedBox(height: 12),
              _socialTile("Signup with Google", Colors.white, isGoogle: true),

              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Already have an account? "),
                  GestureDetector(
                    onTap: () => Navigator.pop(context), // Goes back to Login
                    child: const Text(
                      "Login",
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _simpleInput(String hint, {bool isPass = false}) {
    return TextField(
      obscureText: isPass,
      decoration: InputDecoration(
        hintText: hint,
        suffixIcon: isPass ? const Icon(Icons.visibility_off_outlined) : null,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Widget _socialTile(String text, Color col, {bool isGoogle = false}) {
    return Container(
      width: double.infinity,
      height: 55,
      decoration: BoxDecoration(
        color: col,
        borderRadius: BorderRadius.circular(12),
        border: isGoogle ? Border.all(color: Colors.grey.shade300) : null,
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            color: isGoogle ? Colors.black54 : Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

