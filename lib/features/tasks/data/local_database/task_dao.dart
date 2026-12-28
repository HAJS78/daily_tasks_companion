
import 'package:daily_tasks_companion/core/database/app_database.dart';
import 'package:daily_tasks_companion/features/tasks/data/local_database/task_table.dart';
import 'package:drift/drift.dart';

part 'task_dao.g.dart';

@DriftAccessor(tables: [Tasks])
class TasksDao extends DatabaseAccessor<DailyTasksDb>
    with _$TasksDaoMixin
{
  TasksDao(super.db);


//we need to add try/catch blocks for all these to handle failure situations 
Future<int> addNewTask(TasksCompanion task)
  {
    return into(tasks).insert(task);
    
  }

Future<List<TaskRow>> getAllTasks()
  {
    return select(tasks).get();
  }

Future<int> deleteTask(int id)
  {
    return (delete(tasks)..where((t) => t.id.equals(id))).go();
  }

 //one column only is changing why do we need the whole row data?
 Future<bool> markTaskAsCompleted(TasksCompanion task)
 {

    return update(tasks).replace(task);
 }

 Future<TaskRow?> getTaskDetails(int taskId)
  {
       
  
  return (select(tasks)..where((t)=>t.id.equals(taskId))).getSingleOrNull();

  
   

  }




}

