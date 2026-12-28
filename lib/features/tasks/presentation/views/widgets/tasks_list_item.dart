import 'package:flutter/material.dart';

class TasksListItem extends StatelessWidget 
{
  final String taskTitle;
  final bool? isCompleted;
  final ValueChanged<bool?>? onCheckboxChanged;
  final VoidCallback deleteTask;
   
  const TasksListItem({super.key, 
  required this.taskTitle,
  required this.isCompleted,
  required this.onCheckboxChanged,
  required this.deleteTask

  
  });
 
  @override
  Widget build(BuildContext context) 
  {
       return ListTile(
      leading:Checkbox(value: isCompleted, onChanged: onCheckboxChanged),
      title: Text(taskTitle,style: TextStyle(decoration: isCompleted!?TextDecoration.lineThrough:TextDecoration.none)),
      trailing: IconButton(onPressed: deleteTask, icon:Icon(Icons.delete)) ,
    
      );
  }




}