import 'package:material_ui/material_ui.dart';

class LoginButton extends StatefulWidget {
  const LoginButton({super.key, required this.textButton, this.onPressed});
  final dynamic textButton;
  final VoidCallback? onPressed;

  @override
  State<LoginButton> createState() => _LoginButtonState();
}

class _LoginButtonState extends State<LoginButton> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: widget.onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: Colors.lightBlue,
          // minimumSize: Size(300, 40),
        ),

        child: widget.textButton,
      ),
    );
  }
}

class LogInGoogle extends StatelessWidget {
  const LogInGoogle({super.key, this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      style: FilledButton.styleFrom(backgroundColor: Colors.blueAccent),
      onPressed: onPressed,
      child: Text("Login with google"),
    );
  }
}
