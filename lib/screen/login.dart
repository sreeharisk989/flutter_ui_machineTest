import 'package:flutter/material.dart';
import 'package:flutter_ui_application/screen/button/buttons.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    double screenwidth = MediaQuery.of(context).size.width;
    double screenheight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("LOGIN", style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: screenheight * 0.03),
            Stack(
              children: [
                CircleAvatar(
                  radius: 55,
                  backgroundColor: const Color.fromARGB(255, 99, 64, 196),
                ),
                Padding(
                  padding: const EdgeInsets.all(30.0),
                  child: Icon(Icons.person, size: 50, color: Colors.white),
                ),
              ],
            ),
            SizedBox(height: screenheight * 0.025),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                height: screenheight * 0.06,
                width: screenwidth * 0.8,
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Your Email",
                    filled: true,
                    fillColor: const Color.fromARGB(255, 218, 198, 253),
                    prefixIcon: Icon(Icons.person),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none
                    )
                  ),
                ),
              ),
            ),
            SizedBox(
              height: screenheight * 0.06,
              width: screenwidth * 0.8,
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Password",
                  filled: true,
                  fillColor: const Color.fromARGB(255, 218, 198, 253),

                  prefixIcon: Icon(Icons.lock),
                  suffixIcon: Icon(Icons.visibility),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none
                    )
                ),
              ),
            ),
            SizedBox(height: screenheight * 0.015),
            ButtonSignUp(
              color: const Color.fromARGB(255, 99, 64, 196),
              buttonName: "SIGNUP",
              height: screenheight * 0.06,
              width: screenwidth * 0.8,
              onTap: () {
                Navigator.pushNamed(context, '/products');
              },
            ),
            SizedBox(height: screenheight * 0.02),
            Padding(
              padding: const EdgeInsets.only(left: 100),
              child: Row(
                children: [
                  Text(
                    "Already have an account?",
                    style: TextStyle(color: Colors.grey),
                  ),
                  Text(
                    "Sign",
                    style: TextStyle(color: Color.fromARGB(255, 99, 64, 196)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
