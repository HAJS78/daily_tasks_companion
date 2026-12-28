import 'package:daily_tasks_companion/features/tasks/domain/entities/task.dart';

abstract class TaskRepository 
{

Future<List<Task>> fetchTasks();
Future<int> addTask(Task task); 
Future<bool> deleteTask(int id);  
Future<bool> markTaskAsCompleted(Task task);
Future<Task?> showTaskDetails(int id);
}

