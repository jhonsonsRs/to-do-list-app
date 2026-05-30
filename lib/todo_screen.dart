import 'package:flutter/material.dart';

class Task {
  String name;
  bool isCompleted;
  Task(this.name, this.isCompleted);
}

class TodoScreen extends StatefulWidget{
  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen>{
  List<Task> tasks = [
    Task('Buy groceries', false),
    Task('Walk the dog', true),
    Task('Read a book', false),
    Task('Call mom', false),
  ];
  final TextEditingController _controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Tasks'),
        backgroundColor: Colors.deepPurple,
      ),
      body: tasks.isEmpty ? Center(child: Text('No tasks yet!')) :
      ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index){
          return ListTile(
            title: Text(tasks[index].name, style: TextStyle(
              decoration: tasks[index].isCompleted ? TextDecoration.lineThrough : null
            ),),
            trailing: IconButton(onPressed: (){
              setState((){
                tasks.removeAt(index);
              });
            }, icon: Icon(Icons.delete)),
            onTap: () {
              setState(() {
                tasks[index].isCompleted = !tasks[index].isCompleted;
              });
            },
          );
        }
      ),
      floatingActionButton: FloatingActionButton(onPressed: () {
        showDialog(
          context: context, 
          builder: (context) => AlertDialog(
            content: TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Task Name',
              ),
            ),
            actions: [
              TextButton(onPressed: () {
                _controller.clear();
                Navigator.pop(context);
              }, 
              style: TextButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
              ),
              child: Text('Cancel')),
              TextButton(onPressed: () {
                if(_controller.text.isNotEmpty){
                  setState((){
                    tasks.add(Task(_controller.text, false));
                  });
                  _controller.clear();
                  Navigator.pop(context);
                }
              }, 
              style: TextButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
              ),
              child: Text('Add'),
              )
            ],
          )
        );
      }, 
      backgroundColor: Colors.deepPurple,
      child: Icon(Icons.add),),
    );
  }
}