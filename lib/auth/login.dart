import 'package:material_ui/material_ui.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final email = TextEditingController();
  final password = TextEditingController();
  bool hidePassword = true;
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
                  Center(
                    child: Container(
                      width: 100.0,
                      height: 100.0,
                      padding: EdgeInsets.all(0),
                      alignment: Alignment.center,

                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(70),
                      ),
                      child: CircleAvatar(
                        radius: 45,
                        backgroundImage: AssetImage(
                          "assets/images/6014570621506883297_121.jpg",
                        ),
                      ),
                    ),
                  ),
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
                  TextFormField(
                    style: TextStyle(color: Colors.blue),
                    cursorColor: Colors.blue,
                    decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide(color: Colors.blue),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(35),
                        borderSide: BorderSide(color: Colors.blue),
                      ),

                      filled: true,
                      fillColor: Colors.grey[200],
                      prefixIcon: Icon(Icons.email_outlined),
                      prefixIconColor: Colors.blue,
                      label: Text(
                        "Enter your Email",
                        style: TextStyle(
                          fontSize: 12,
                          color: const Color.fromARGB(111, 0, 0, 0),
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                  SizedBox(height: 10.0),
                  Text("Password"),
                  SizedBox(height: 10.0),
                  TextFormField(
                    style: TextStyle(color: Colors.blue),
                    cursorColor: Colors.blue,
                    controller: password,
                    obscureText: hidePassword,
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.auto,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide(color: Colors.blue),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(35),
                        borderSide: BorderSide(color: Colors.blue),
                      ),
                      suffixIcon: IconButton(
                        color: Colors.blue,
                        onPressed: () {
                          setState(() {
                            hidePassword = !hidePassword;
                          });
                        },
                        icon: Icon(
                          hidePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                      ),
                      filled: true,
                      fillColor: Colors.grey[200],

                      prefixIcon: Icon(Icons.lock_outlined),
                      prefixIconColor: Colors.blue,
                      label: Text(
                        "Enter your Password",
                        style: TextStyle(
                          fontSize: 12,
                          color: const Color.fromARGB(111, 0, 0, 0),
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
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
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {},
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.lightBlue,
                        // minimumSize: Size(300, 40),
                      ),

                      child: Text("Login"),
                    ),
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
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
