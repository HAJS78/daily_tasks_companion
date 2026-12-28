import 'package:daily_tasks_companion/features/tasks/domain/entities/task.dart';
import 'package:daily_tasks_companion/features/tasks/domain/repositories/task_repository.dart';
import 'package:flutter/material.dart';

class AddTaskViewModel extends ChangeNotifier 
  
{

  final TaskRepository taskRepository;

  AddTaskViewModel({required this.taskRepository});

 Future<void> addTasks(String title) async
 {
    final task=Task.create(title: title);
     await taskRepository.addTask(task);
     notifyListeners(); 
   
                            

 }


}