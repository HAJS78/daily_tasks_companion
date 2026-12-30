
import 'package:daily_tasks_companion/features/user/presentation/views/greetings.dart';
import 'package:daily_tasks_companion/features/tasks/presentation/view_models/task_view_model.dart';
import 'package:daily_tasks_companion/features/tasks/presentation/views/add_task_view.dart';
import 'package:daily_tasks_companion/features/tasks/presentation/views/widgets/tasks_list.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class TaskScreen extends StatelessWidget
{
  const TaskScreen({super.key});


   @override
  Widget build(BuildContext context)
  {

    return  Scaffold(appBar:AppBar(title:
          Center(child: const Text("Today Tasks")),
            
      ),body:SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(crossAxisAlignment: .start,
            children: [
                         
                const Greetings(),
                SizedBox(height:24),
                const Text('Today\'s Task'),
                const Expanded(flex:1,child: TasksList())
             
              
            ])
        ),
      ),
      floatingActionButton: FloatingActionButton(onPressed:()=> showAddScreen(context),child: Icon(Icons.add))
      


    );
    
  
  
  }

  void showAddScreen(BuildContext context)async
  {
    final taskModel = context.read<TaskViewModel>();
    await showDialog(context: context, builder: (_) => const AddTaskFormScreen());
    await taskModel.fetchAllTasks();
  }
}