import 'package:daily_tasks_companion/core/database/app_database.dart';
import 'package:daily_tasks_companion/features/user/data/repositories/user_preferences_repository_impl.dart';
import 'package:daily_tasks_companion/features/user/domain/user_preferences_repository.dart';
import 'package:daily_tasks_companion/features/user/presentation/view_models/user_view_model.dart';
import 'package:daily_tasks_companion/features/tasks/data/repositories/task_repository_impl.dart';
import 'package:daily_tasks_companion/features/tasks/domain/repositories/task_repository.dart';
import 'package:daily_tasks_companion/features/tasks/presentation/view_models/add_task_view_model.dart';
import 'package:daily_tasks_companion/features/tasks/presentation/view_models/task_view_model.dart';
import 'package:daily_tasks_companion/features/tasks/presentation/views/task_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


void main() 
{
  
  
  runApp(MultiProvider(providers:[
   
   Provider<DailyTasksDb>(create:(_)=>DailyTasksDb(),dispose: (_,db)=>db.close()
   ),

   Provider<TaskRepository>(create:(context)=>TaskRepositoryImpl(dao: context.read<DailyTasksDb>().tasksDao)),
   
  
   Provider<UserPreferencesRepository>(create:(_)=>UserPreferencesRepositoryImpl()),
  
   ChangeNotifierProvider(create: (context)=>TaskViewModel(taskRepository: context.read<TaskRepository>())),

   ChangeNotifierProvider(create: (context)=>AddTaskViewModel(taskRepository: context.read<TaskRepository>())),
  
   
   ChangeNotifierProvider(create:(context)=>UserViewModel(repository: context.read<UserPreferencesRepository>())..loadUsername() 
   
   )
  
  ],
  
  
  
  
  
  child: DailyTaskCompanion())
  
  );
}

class DailyTaskCompanion extends StatelessWidget 
{
  const DailyTaskCompanion({super.key});

  @override
  Widget build(BuildContext context) 
  {
    return  MaterialApp(debugShowCheckedModeBanner: false,
      
      home: const TaskScreen()
          
        
    );
  }
}
