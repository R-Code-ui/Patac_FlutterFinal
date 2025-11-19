import 'package:flutter/material.dart';
import '../widgets/task_card.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> tasks = ["Buy groceries", "Study Flutter", "Exercise"];

  void addTask(String task) {
    setState(() {
      tasks.add(task);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("TaskFlow")),
      bottomNavigationBar: BottomAppBar(
        color: Colors.blue,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            "Simple Task Organizer",
            style: TextStyle(color: Colors.white),
            textAlign: TextAlign.center,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          Navigator.pushNamed(context, '/add-task', arguments: addTask);
        },
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(12),
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          return TaskCard(
            title: tasks[index],
            onTap: () {
              Navigator.pushNamed(
                context,
                '/task-details',
                arguments: tasks[index],
              );
            },
          );
        },
      ),
    );
  }
}
