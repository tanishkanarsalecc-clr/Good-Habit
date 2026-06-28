import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {

  final VoidCallback login;

  const LoginPage({
    super.key,
    required this.login,
  });

  @override
  State<LoginPage> createState() =>
      _LoginPageState();
}

class _LoginPageState
    extends State<LoginPage> {

  final email =
  TextEditingController();

  final password =
  TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body:

      Stack(

        fit:
        StackFit.expand,

        children: [

          Image.asset(
            "assets/backgrounds/welcome.jpg",
            fit:
            BoxFit.cover,
          ),

          Container(
            color:
            Colors.black54,
          ),

          Center(

            child:

            SingleChildScrollView(

              padding:

              const EdgeInsets.all(
                30,
              ),

              child:

              Container(

                padding:

                const EdgeInsets.all(
                  25,
                ),

                decoration:

                BoxDecoration(

                  borderRadius:

                  BorderRadius.circular(
                    30,
                  ),

                  color:

                  Colors.white
                      .withOpacity(.12),

                ),

                child:

                Column(

                  children: [

                    const Icon(
                      Icons.eco,
                      size: 80,
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    const Text(

                      "Good Habit",

                      style:

                      TextStyle(

                        fontSize: 32,

                        fontWeight:
                        FontWeight.bold,

                      ),

                    ),

                    const SizedBox(
                      height: 30,
                    ),

                    TextField(

                      controller:
                      email,

                      decoration:

                      const InputDecoration(

                        labelText:
                        "Email",

                      ),

                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    TextField(

                      controller:
                      password,

                      obscureText:
                      true,

                      decoration:

                      const InputDecoration(

                        labelText:
                        "Password",

                      ),

                    ),

                    const SizedBox(
                      height: 35,
                    ),

                    ElevatedButton(

                      style:

                      ElevatedButton.styleFrom(

                        minimumSize:

                        const Size(
                          double.infinity,
                          60,
                        ),

                      ),

                      onPressed:
                      widget.login,

                      child:

                      const Text(
                        "Continue",
                      ),

                    ),

                  ],

                ),

              ),

            ),

          ),

        ],

      ),

    );
  }
}