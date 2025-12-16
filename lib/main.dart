import 'package:flutter/material.dart';
import 'widgets/counter.dart';
import 'widgets/todo.dart';

void main() {
  runApp(const MyApp());
}

/// Root of the application
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Project(),
    );
  }
}

/// Model class for a Task
class Task {
  String title;
  bool status;

  Task({required this.title, required this.status});
}

/// Global task list
List li = [
];

/// Text controller for dialog input
final TextEditingController myController = TextEditingController();

/// Temporary variable to store new task title
String newTaskTitle = "";

/// Add a new task to the list
void addNew() {
  li.add(Task(title: newTaskTitle, status: false));
  myController.clear();
}

/// Count completed tasks
int calculateMyTrueTask() {
  int trueTasks = 0;
  for (var item in li) {
    if (item.status) {
      trueTasks++;
    }
  }
  return trueTasks;
}

/// Main Project Widget
class Project extends StatefulWidget {
  const Project({super.key});

  @override
  State<Project> createState() => _ProjectState();
}

class _ProjectState extends State<Project> {

  /// Toggle task completion status
  void changeStatus(int index) {
    setState(() {
      li[index].status = !li[index].status;
    });
  }

  /// Delete a task
  void deleteTask(int index) {
    setState(() {
      li.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 23, 32, 42),

      /// AppBar
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 31, 46, 60),
        title: const Text(
          "To Do App",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 236, 240, 241),
          ),
        ),
        actions: [
          /// Clear all tasks
          IconButton(
            icon: const Icon(
              Icons.delete_forever,
              color: Colors.redAccent,
              size: 30,
            ),
            onPressed: () {
              setState(() {
                li.clear();
              });
            },
          ),
        ],
      ),

      /// Floating Action Button (Add Task)
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.grey,
        child: const Icon(Icons.add),
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => _buildAddTaskDialog(context),
          );
        },
      ),

      /// Main Body
      body: Column(
        children: [
          /// Counter Widget
          Counter(
            calulateTrue: calculateMyTrueTask(),
            lenghtList: li.length,
          ),

          /// Task List
          Expanded(
            child: ListView.builder(
              itemCount: li.length,
              itemBuilder: (context, index) {
                return TodoCard(
                  newTaskTitle: li[index].title,
                  doneOrNot: li[index].status,
                  index: index,
                  changeStatus: changeStatus,
                  deleteTask: deleteTask,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// Dialog for adding a new task
  Widget _buildAddTaskDialog(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(35),
      ),
      child: Container(
        height: 300,
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Enter new Task",
              style: TextStyle(fontSize: 25),
            ),
            const SizedBox(height: 45),

            /// Input Field
            TextField(
              controller: myController,
              maxLength: 20,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.add_card),
              ),
            ),

            /// Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextButton(
                  child: const Text("ADD", style: TextStyle(fontSize: 20)),
                  onPressed: () {
                    newTaskTitle = myController.text;
                    setState(addNew);
                    Navigator.pop(context);
                  },
                ),
                TextButton(
                  child: const Text(
                    "CLOSE",
                    style: TextStyle(color: Colors.red, fontSize: 20),
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
