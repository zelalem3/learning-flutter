import 'package:flutter/material.dart';

class TaskTile extends StatelessWidget {
  final bool isChecked;
  final String taskTitle;

  // Using explicit, type-safe callback signatures
  final ValueChanged<bool?>
  checkboxCallback; // Equivalent to: void Function(bool?)
  final VoidCallback longPressCallback; // Equivalent to: void Function()

  const TaskTile({
    super.key, // Good practice to include the key for widget trees
    required this.isChecked,
    required this.taskTitle,
    required this.checkboxCallback,
    required this.longPressCallback,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      // We pass the reference directly. Because 'longPressCallback' takes
      // no arguments, and 'onLongPress' expects no arguments, it's a perfect match.
      onLongPress: longPressCallback,
      title: Text(
        taskTitle,
        style: TextStyle(
          decoration: isChecked ? TextDecoration.lineThrough : null,
        ),
      ),
      trailing: Checkbox(
        activeColor: Colors.lightBlueAccent,
        value: isChecked,
        // We pass the reference directly. Because 'checkboxCallback' expects
        // a 'bool?', and 'onChanged' provides a 'bool?', it's a perfect match.
        onChanged: checkboxCallback,
      ),
    );
  }
}
