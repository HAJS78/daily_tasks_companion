import 'package:daily_tasks_companion/features/tasks/presentation/view_models/task_view_model.dart';
import 'package:daily_tasks_companion/features/tasks/presentation/views/widgets/tasks_list_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TasksList extends StatefulWidget
{
  const TasksList({super.key});

  @override
  State<TasksList> createState() => _TasksListState();
}

class _TasksListState extends State<TasksList> 
{


  @override
  void initState() 
  {
    super.initState();
    final model=context.read<TaskViewModel>();
    
    WidgetsBinding.instance.addPostFrameCallback(
    
    (_) 
    {
       model.fetchAllTasks();
        
   
    });


  }
  
 
  @override
  Widget build(BuildContext context) 
  {
    
   
   return  Consumer<TaskViewModel>(builder:(context,model,child)
   {
      if(model.tasksList.isEmpty)
      {
        return Center(child:Text('No tasks today'));
      }
      return
        ListView.separated(
                itemCount: model.tasksList.length,
                itemBuilder:(context,index)
                {
               final task=model.tasksList[index];
               return TasksListItem(taskTitle: task.title, 
               isCompleted:task.isCompleted,onCheckboxChanged:(val) =>_onCheckboxChanged(val,task.id!),deleteTask:()=> _deleteTask(task.id!),
              
              
              );
                     
              
              
                } ,
                separatorBuilder:(context,index)
                {
              return  Divider(thickness:1);
              
                }
              
              
              
              );
   }
   );
  }

  void _onCheckboxChanged(bool? value,int taskId) 
  {

    final model=context.read<TaskViewModel>();
    model.markTaskAsCompleted(value,taskId);

  }

  void _deleteTask(int id) async
  {
    
    final model=context.read<TaskViewModel>();
    await  model.deleteTask(id);
    await  model.fetchAllTasks();
    
    // add snackbar to give users some time incase they want to undo deletion 

  }


}