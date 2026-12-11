import 'package:material_ui/material_ui.dart';

//!email form:

class EmailForm extends StatelessWidget {
  const EmailForm({
    super.key,
    required this.label,
    required this.icon,
    required this.controller,
    required this.validator,
  });
  final String label;
  final TextEditingController controller;
  final Widget icon;
  final String? Function(String? value)? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      controller: controller,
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
  const PassForm({
    super.key,
    required this.label,
    required this.controller,
    required this.validator,
  });

  final String? Function(String? value)? validator;

  final String label;
  final TextEditingController controller;

  @override
  State<PassForm> createState() => _PassFormState();
}

class _PassFormState extends State<PassForm> {
  bool hidePassword = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: widget.validator,
      controller: widget.controller,
      style: const TextStyle(color: Colors.blue, fontSize: 15),
      cursorColor: Colors.blue,
      obscureText: hidePassword,
      decoration: InputDecoration(
        floatingLabelBehavior: FloatingLabelBehavior.auto,

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: const BorderSide(color: Colors.blue, width: 1),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: const BorderSide(color: Colors.blue, width: 1.8),
        ),

        filled: true,
        fillColor: Colors.grey[200],

        prefixIcon: const Icon(Icons.lock_outline),
        prefixIconColor: Colors.blue,

        suffixIcon: IconButton(
          color: Colors.blue,
          splashRadius: 20,
          tooltip: hidePassword ? "Show password" : "Hide password",
          onPressed: () {
            setState(() {
              hidePassword = !hidePassword;
            });
          },
          icon: Icon(
            hidePassword
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
          ),
        ),

        label: Text(
          widget.label,
          style: const TextStyle(
            fontSize: 12,
            color: Color.fromARGB(111, 0, 0, 0),
          ),
        ),

        border: OutlineInputBorder(borderRadius: BorderRadius.circular(25)),
      ),
    );
  }
}
