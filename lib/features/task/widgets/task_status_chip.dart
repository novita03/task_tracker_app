import 'package:flutter/material.dart';

class TaskStatusChip
    extends StatelessWidget {
  final bool isDone;

  const TaskStatusChip({
    super.key,
    required this.isDone,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 5,
      ),

      decoration: BoxDecoration(
        color: isDone
            ? const Color(
                0xFFE8F7EE,
              )
            : const Color(
                0xFFFFF4E5,
              ),

        borderRadius:
            BorderRadius.circular(
          15,
        ),
      ),

      child: Text(
        isDone ? 'Done' : 'Pending',

        style: TextStyle(
          fontSize: 11,
          fontWeight:
              FontWeight.w600,
          color: isDone
              ? const Color(
                  0xFF1E8E5A,
                )
              : const Color(
                  0xFFCC7A00,
                ),
        ),
      ),
    );
  }
}