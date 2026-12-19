import 'dart:math';

import 'package:material_ui/material_ui.dart';

final randomizer = Random();

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});

  @override
  State<DiceRoller> createState() {
    return _DiceRollerState();
  }
}

class _DiceRollerState extends State<DiceRoller> {
  var activeDiceValue = 4;
  var activeDiceImage = 'assets/images/dice-1.png';

  void rollDice() {
    activeDiceValue = randomizer.nextInt(6) + 1;
    setState(
      () {
        activeDiceImage = 'assets/images/dice-$activeDiceValue.png';
      },
    );
    print('Changing dice...');
  }

  @override
  Widget build(context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(activeDiceImage, width: 200),
        TextButton(
          onPressed: rollDice,
          style: TextButton.styleFrom(
            padding: EdgeInsets.only(top: 20),
            foregroundColor: Colors.white,
            textStyle: TextStyle(fontSize: 28),
          ),
          child: const Text('Roll dice'),
        ),
      ],
    );
  }
}
