import 'package:flutter/material.dart';
import 'package:pr08_dialogos_y_splash/core/app_colors.dart';
import 'package:pr08_dialogos_y_splash/models/user.dart';
import 'package:pr08_dialogos_y_splash/routing/routes.dart';

class VistaA extends StatefulWidget {
  const VistaA({super.key});

  @override
  State<VistaA> createState() => _VistaAState();
}

class _VistaAState extends State<VistaA> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final User user = User(username: "", password: "");

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login Page', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(25.0),
            child: Center(
              child: SizedBox(
                width: 500.0,
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 100.0,
                          right: 100.0,
                          top: 50.0,
                          bottom: 30.0,
                        ),
                        child: SizedBox(
                          width: 300.0,
                          child: Image.network(
                            "https://upload.wikimedia.org/wikipedia/commons/1/17/Google-flutter-logo.png",
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 7.0),
                        child: TextFormField(
                          controller: usernameController,
                          cursorColor: Colors.black,
                          decoration: InputDecoration(
                            hintText: "Username",
                            border: const OutlineInputBorder(),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: AppColors.primary),
                            ),
                          ),
                          validator: user.validarUsername,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 7.0),
                        child: TextFormField(
                          controller: passwordController,
                          cursorColor: Colors.black,
                          obscureText: true,
                          decoration: InputDecoration(
                            hintText: "Password",
                            border: const OutlineInputBorder(),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: AppColors.primary),
                            ),
                          ),
                          validator: user.validarPassword,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: GestureDetector(
                          onTap: () {
                            user.forgotPassword();
                          },
                          child: Text(
                            "Forgot password",
                            style: TextStyle(color: AppColors.primary),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 200.0,
                        height: 40.0,
                        child: ElevatedButton(
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              String username = usernameController.text;
                              String password = passwordController.text;

                              if (user.validarLogin(username, password)) {
                                Navigator.pushReplacementNamed(
                                  context,
                                  Routes.cities,
                                  arguments: username,
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Login incorrecto'),
                                  ),
                                );
                              }
                            }
                          },
                          style: ButtonStyle(
                            backgroundColor: WidgetStatePropertyAll(
                              AppColors.primary,
                            ),
                            shape: WidgetStateProperty.all(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                          ),
                          child: const Text(
                            'Login',
                            style: TextStyle(color: Colors.white),
                            textScaler: TextScaler.linear(1.5),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const Expanded(
            child: Padding(
              padding: EdgeInsets.all(10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [Text("New User? Create Account")],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
