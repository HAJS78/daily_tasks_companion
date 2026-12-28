
import 'package:daily_tasks_companion/features/user/data/local_persistence/shared_preferences_username.dart';

import '../../domain/user_preferences_repository.dart';

class UserPreferencesRepositoryImpl implements UserPreferencesRepository
{
  @override
 
  Future<String?> getUsername() async
  { 
     String? userName= await SharedPreferencesUsername.loadUsername();
     return  userName;
  }
  @override
  Future<void> saveUsername(String name)async 
  {
     await SharedPreferencesUsername.saveUsername(name);
  }

}