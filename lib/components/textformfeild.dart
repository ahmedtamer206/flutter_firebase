import 'package:material_ui/material_ui.dart';

//!email form:

class EmailForm extends StatelessWidget {
  const EmailForm({super.key, required this.label , required this.icon});
  final String label;
  final dynamic icon;

  @override
  Widget build(BuildContext context) {
    final email = TextEditingController();
    

    return TextFormField(
      controller: email,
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
        prefixIcon: icon,
        prefixIconColor: Colors.blue,
        label: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: const Color.fromARGB(111, 0, 0, 0),
          ),
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}

//!password form:

class PassForm extends StatefulWidget {
  const PassForm({super.key, required this.label});
  final String label;

  @override
  State<PassForm> createState() => _PassFormState();
}

class _PassFormState extends State<PassForm> {
  final password = TextEditingController();
  bool hidePassword = true;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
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
          icon: Icon(hidePassword ? Icons.visibility_off : Icons.visibility),
        ),
        filled: true,
        fillColor: Colors.grey[200],

        prefixIcon: Icon(Icons.lock_outlined),
        prefixIconColor: Colors.blue,
        label: Text(
          widget.label,
          style: TextStyle(
            fontSize: 12,
            color: const Color.fromARGB(111, 0, 0, 0),
          ),
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}
