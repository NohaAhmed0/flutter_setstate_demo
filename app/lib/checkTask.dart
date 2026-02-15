import 'package:flutter/material.dart';
class checkTask extends StatelessWidget {
  final String taskName;
  final bool value;
  final  Function(bool?)? onChanged;

  const checkTask({
    Key? key,
    required this.taskName,
    required this.value,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Checkbox(
            value: value,
            onChanged: onChanged,
          ),
        ),
        Text(
          taskName,
          style: TextStyle(fontSize: 25),
        ),
      ],
    );
  }
}
