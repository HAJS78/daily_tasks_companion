


import 'package:daily_tasks_companion/core/database/settings.dart';
import 'package:daily_tasks_companion/features/tasks/data/local_database/task_dao.dart';
import 'package:daily_tasks_companion/features/tasks/data/local_database/task_table.dart';
import 'package:drift/drift.dart';


part 'app_database.g.dart';

@DriftDatabase(tables:[Tasks],
daos: [TasksDao]
)
class DailyTasksDb extends _$DailyTasksDb
{

  DailyTasksDb():super(openConnection());

  @override
  int get schemaVersion => 1;  
  


 
}