import 'package:flutter_firebase/components/buttons.dart';
import 'package:flutter_firebase/components/customlogoauth.dart';
import 'package:flutter_firebase/components/textformfeild.dart';
import 'package:material_ui/material_ui.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key, this.controller});
  final TextEditingController? controller;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          padding: EdgeInsets.all(25),
          child: ListView(
            children: [
              Column(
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
                  LoginButton(textButton: Text("Login")),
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
