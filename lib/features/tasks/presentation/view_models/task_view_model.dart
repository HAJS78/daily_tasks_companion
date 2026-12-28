
import 'package:daily_tasks_companion/features/tasks/domain/entities/task.dart';
import 'package:daily_tasks_companion/features/tasks/domain/repositories/task_repository.dart';
import 'package:flutter/material.dart';

class TaskViewModel extends ChangeNotifier 
  
{

  final TaskRepository taskRepository;

 TaskViewModel({required this.taskRepository});

 
 List<Task> _tasksList=[];

 List<Task> get tasksList=>_tasksList;

 Future<void> fetchAllTasks()async
 {
 _tasksList.clear();
 _tasksList=await taskRepository.fetchTasks();
 notifyListeners(); 

 }


 void markTaskAsCompleted(bool? val,int taskId) async
 {
   Task selectedTask=_tasksList.firstWhere((t)=>t.id==taskId);

   _updateIsCompletedFieldIntasksList(selectedTask,val);
    
      
   if(await taskRepository.markTaskAsCompleted(_tasksList.firstWhere((t)=>t.id==taskId)))
   {
    notifyListeners();
   }
   else
   {
    //if db failed/or User undo delete op, we need to rinsert deleted item in _tasklist

   }
 

 }

 void _updateIsCompletedFieldIntasksList(Task oldTask,bool? val)
 {
     int tasklIndex=-1;
     for(int i =0;i<_tasksList.length;i++)
     {
       if(_tasksList[i].id==oldTask.id)
       {
        tasklIndex=i;
        break;
       }
     }
  
     tasksList[tasklIndex] =Task.existing(id:oldTask.id,title:oldTask.title,isCompleted: val!);
  
   
 }
 
 
 Future<bool> deleteTask(int id) async
 {
  
  for(var t in _tasksList)
  {
    if(t.id==id)
    {
      _tasksList.remove(t);
      break;
      
    }
  }
 
 return await taskRepository.deleteTask(id);
 
 }


 



}