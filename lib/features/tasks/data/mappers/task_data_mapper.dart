import 'package:daily_tasks_companion/core/database/app_database.dart';
import 'package:daily_tasks_companion/features/tasks/domain/entities/task.dart';
import 'package:drift/drift.dart';



class TaskDataMapper 
{

  static Task toEntity(TaskRow driftRow)
  {

    return Task.existing(id:driftRow.id, title:driftRow.title, isCompleted:driftRow.isCompleted);

  }


  static TasksCompanion toCompanion(Task task)
  {

   
   return TasksCompanion(
    title:Value(task.title),
    isCompleted: Value(task.isCompleted)
    
    );
  }
    static TasksCompanion toCompanionWithId(Task task)
  {

   
   return TasksCompanion(
    id:Value(task.id!),
    title:Value(task.title),
    isCompleted: Value(task.isCompleted)
    
    );
   
 

  }



}


 


