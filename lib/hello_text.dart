import 'package:material_ui/material_ui.dart';

class HelloText extends StatelessWidget {
  const new(this.text, {super.key});

  final text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: Colors.white,
        fontSize: 28,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
