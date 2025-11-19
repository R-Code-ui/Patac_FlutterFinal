import 'package:flutter/material.dart';

class TaskDetailsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final String task = ModalRoute.of(context)!.settings.arguments as String;

    return Scaffold(
      appBar: AppBar(title: Text("Task Details")),
      body: Container(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(Icons.task, size: 100, color: Colors.blue),
            SizedBox(height: 20),
            Text(
              task,
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            Expanded(
              child: Text(
                "This is a simple description page.\n"
                "You can expand this for your project.",
                style: TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
