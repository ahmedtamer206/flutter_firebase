import 'package:material_ui/material_ui.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          padding: EdgeInsets.all(10),
          child: ListView(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 50.0),
                  Center(
                    child: Container(
                      width: 70.0,
                      height: 70.0,
                      padding: EdgeInsets.all(10),
                      alignment: Alignment.center,

                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(70),
                      ),
                      child: Image.asset(
                        "assets/images/6014570621506883297_121.jpg",
                        width: 50.0,
                        height: 50.0,
                        // fit: BoxFit.fill,
                      ),
                    ),
                  ),
                  Text("Login", style: TextStyle(fontSize: 30.0)),
                  SizedBox(height: 10.0),
                  Text(
                    "Login to continue using the app",
                    style: TextStyle(color: Colors.grey),
                  ),
                  Text("Email"),
                  SizedBox(height: 10.0),
                  TextFormField(
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.grey[200],
                      hint: Text("Enter your Email"),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(50),
                        borderSide: BorderSide(color: Colors.grey)
                      ),
                    ),
                  ),
                  SizedBox(height: 10.0),
                  Text("Password"),
                  SizedBox(height: 10.0),
                  TextFormField(
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.grey[400],
                      hint: Text("Enter your Password"),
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
