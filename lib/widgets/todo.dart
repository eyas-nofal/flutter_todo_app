import 'package:flutter/material.dart';

/// Single Todo Card Widget
class TodoCard extends StatelessWidget {
  final String newTaskTitle;
  final bool doneOrNot;
  final Function changeStatus;
  final Function deleteTask;
  final int index;

  const TodoCard({
    super.key,
    required this.newTaskTitle,
    required this.doneOrNot,
    required this.changeStatus,
    required this.deleteTask,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        changeStatus(index);
      },

      child: Container(
        margin: const EdgeInsets.all(10),
        padding: const EdgeInsets.all(17),
        height: 90,
        decoration: BoxDecoration(
          color: Colors.grey,
          borderRadius: BorderRadius.circular(15),
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            /// Task title
            Text(
              newTaskTitle,
              style: TextStyle(
                fontSize: 30,
                color: Colors.white,
                decoration: doneOrNot
                    ? TextDecoration.lineThrough
                    : TextDecoration.none,
              ),
            ),

            /// Icons
            Row(
              children: [
                Icon(
                  doneOrNot ? Icons.done : Icons.close,
                  color: doneOrNot ? Colors.green : Colors.red,
                  size: 30,
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.redAccent),
                  onPressed: () {
                    deleteTask(index);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
