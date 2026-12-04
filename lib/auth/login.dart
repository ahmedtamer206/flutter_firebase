import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_firebase/widgets/auth_buttons.dart';
import 'package:flutter_firebase/widgets/avatar.dart';
import 'package:flutter_firebase/widgets/textformfeild.dart';
import 'package:material_ui/material_ui.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key, this.controller});
  final TextEditingController? controller;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    GlobalKey<FormState> formState = GlobalKey<FormState>();
    return SafeArea(
      child: Scaffold(
        body: Container(
          padding: EdgeInsets.all(25),
          child: ListView(
            children: [
              Form(
                autovalidateMode: AutovalidateMode.onUserInteraction,
                key: formState,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 50.0),
                    LogoAuth(),
                    SizedBox(height: 30.0),
                    Center(
                      child: Text(
                        "Welcome To todoit",
                        style: TextStyle(fontSize: 30.0),
                      ),
                    ),
                    SizedBox(height: 10.0),
                    Center(
                      child: Text(
                        "Please, Login to continue",
                        style: TextStyle(color: Colors.grey, fontSize: 15),
                      ),
                    ),
                    SizedBox(height: 15.0),
                    Text("Email"),
                    SizedBox(height: 10.0),
                    EmailForm(
                      validator: (value) {
                        if (value == "") {
                          return "Error";
                        }
                        return null;
                      },
                      controller: emailController,
                      label: "Enter Your email",
                      icon: Icon(Icons.email_outlined),
                    ),
                    SizedBox(height: 10.0),
                    Text("Password"),
                    SizedBox(height: 10.0),
                    PassForm(
                      label: "Enter Your Password",
                      controller: passwordController,
                    ),
                    SizedBox(height: 10.0),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        "Forgot Password ?",
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    LoginButton(
                      textButton: Text("Login"),
                      onPressed: () async {
                        if (formState.currentState!.validate()) {
                          try {
                            await FirebaseAuth.instance
                                .signInWithEmailAndPassword(
                                  email: emailController.text,
                                  password: passwordController.text,
                                );
                            if (!context.mounted) return;

                            Navigator.of(context).pushReplacementNamed("home");
                          } on FirebaseAuthException catch (e) {
                            if (e.code == 'user-not-found') {
                              debugPrint("No user");
                            } else if (e.code == 'wrong-password') {
                              debugPrint("No user");
                            }
                          }
                        } else {
                          debugPrint("Error");
                        }
                      },
                    ),
                    SizedBox(height: 20.0),
                    Row(
                      children: [
                        Expanded(child: Divider(thickness: 1.0)),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6.0),
                          child: Text(
                            "Or Login With",
                            style: TextStyle(fontSize: 13),
                          ),
                        ),
                        Expanded(child: Divider(thickness: 1.0)),
                      ],
                    ),
                    SizedBox(height: 20.0),
                  ],
                ),
              ),
              LogInGoogle(),
              SizedBox(height: 20.0),
              InkWell(
                onTap: () {
                  Navigator.of(context).pushReplacementNamed("signup");
                },
                child: Center(
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(text: "Dont have account? "),

                        TextSpan(
                          text: "Register",
                          style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
