import 'package:flutter/material.dart';

class AddTaskPage extends StatelessWidget {
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final Function addTask =
        ModalRoute.of(context)!.settings.arguments as Function;

    return Scaffold(
      appBar: AppBar(title: Text("Add Task")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text("Enter New Task:", style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            TextField(
              controller: controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Task name...",
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Add Task"),
              onPressed: () {
                if (controller.text.isNotEmpty) {
                  addTask(controller.text);
                  Navigator.pop(context);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
