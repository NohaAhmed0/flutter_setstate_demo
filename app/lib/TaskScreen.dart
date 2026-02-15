import 'package:flutter/material.dart';
import 'Task.dart';
import 'checkTask.dart';
class taskScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _taskScreenState();
}

class _taskScreenState extends State<taskScreen> {
  List<Task> task = [
    Task("finish selected lab", false),
    Task("finish oop", false),
    Task("finish app", false),
    Task("finish cloud ", false),
    Task("finish ai", false),
    Task("finish graphic", false),

  ];

  List<Task> completeTask = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        centerTitle: true,
        title: Text(
          'Task',
          style: TextStyle(fontSize: 30, color: Colors.white),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: Text("Task",
                style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
          ),

          SizedBox(
            height: 200,
            child: ListView.builder(
              itemCount: task.length,
              itemBuilder: (context, index) {
                return checkTask(
                  taskName: task[index].taskName,
                  value: task[index].checkBox,
                  onChanged: (newValue) {
                    setState(() {
                      task[index].checkBox = newValue!;
                      if (newValue){
                        completeTask.add(task[index]);
                        task.removeAt(index);
                      }
                    });
                  },
                );
              },
            ),
          ),

          SizedBox(height: 3),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: Text("Task complete",
                style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
          ),
          SizedBox(
          height: 200,
          child: ListView.builder(
    itemCount: completeTask.length,
    itemBuilder: (context, index) {
    return checkTask(
    taskName: completeTask[index].taskName,
    value: completeTask[index].checkBox,
    onChanged:null,

    );
    },
    ),
    ),



        ],
      ),
    );
  }
}
