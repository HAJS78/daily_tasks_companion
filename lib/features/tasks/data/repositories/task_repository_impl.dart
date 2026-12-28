//import 'package:daily_tasks_companion/core/database/app_database.dart';
import 'package:daily_tasks_companion/features/tasks/data/local_database/task_dao.dart';
import 'package:daily_tasks_companion/features/tasks/data/mappers/task_data_mapper.dart';
import 'package:daily_tasks_companion/features/tasks/domain/repositories/task_repository.dart';
import 'package:daily_tasks_companion/features/tasks/domain/entities/task.dart';

class TaskRepositoryImpl implements TaskRepository
{
  
  

  final TasksDao dao;

  TaskRepositoryImpl({required this.dao});
  
  @override
  Future<int> addTask(Task task) async
  {
    final taskRow=TaskDataMapper.toCompanion(task);
    return await dao.addNewTask(taskRow);
  }

  @override
  Future<bool> deleteTask(int id) async
  {
    
    final result=await dao.deleteTask(id);
    return result==1;
  
  }

  @override
  Future<List<Task>> fetchTasks() async
  {
    
   
   final result= await dao.getAllTasks();
   
   List<Task> list=[];

  for(var i in result)
  {

   list.add(TaskDataMapper.toEntity(i));

  }

  return list;



  }

  @override
  Future<bool> markTaskAsCompleted(Task task) async
  {
    final taskRow=TaskDataMapper.toCompanionWithId(task);
    
    final result =await dao.markTaskAsCompleted(taskRow);

    return result;
  }

  @override
  Future<Task?> showTaskDetails(int id) async
  {
      final detailsRow= await dao.getTaskDetails(id);
      if(detailsRow!=null)
      {
      return TaskDataMapper.toEntity(detailsRow);
      }

      return null;
  }



}