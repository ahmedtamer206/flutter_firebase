import 'package:material_ui/material_ui.dart';

class LogoAuth extends StatelessWidget {
  const LogoAuth({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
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
    );
  }
}
