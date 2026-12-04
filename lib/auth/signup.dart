import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_firebase/components/buttons.dart';
import 'package:flutter_firebase/components/customlogoauth.dart';
import 'package:flutter_firebase/components/textformfeild.dart';
import 'package:material_ui/material_ui.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final email = TextEditingController();
  final password = TextEditingController();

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
                  Text("Username"),
                  SizedBox(height: 10.0),
                  EmailForm(
                    label: "Enter Your username",
                    icon: Icon(Icons.person_2_outlined),
                  ),
                  SizedBox(height: 10.0),

                  Text("Email"),
                  SizedBox(height: 10.0),
                  EmailForm(
                    label: "Enter Your email",
                    icon: Icon(Icons.email_outlined),
                  ),
                  SizedBox(height: 10.0),
                  Text("Password"),
                  SizedBox(height: 10.0),
                  PassForm(label: "Enter Your Password"),

                  SizedBox(height: 20.0),
                  LoginButton(
                    textButton: Text("SignUp"),
                    onPressed: () async {
                      try {
                        final credential = await FirebaseAuth.instance
                            .createUserWithEmailAndPassword(
                              email: email.text,
                              password: password.text,
                            );
                      } on FirebaseAuthException catch (e) {
                        if (e.code == 'weak-password') {
                          debugPrint('The password provided is too weak.');
                        } else if (e.code == 'email-already-in-use') {
                          debugPrint(
                            'The account already exists for that email.',
                          );
                        }
                      } catch (e) {
                        debugPrint("$e");
                      }
                    },
                  ),
                  SizedBox(height: 20.0),
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pushReplacementNamed("login");
                    },
                    child: Center(
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(text: "have an account? "),

                            TextSpan(
                              text: "login",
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
            ],
          ),
        ),
      ),
    );
  }
}
