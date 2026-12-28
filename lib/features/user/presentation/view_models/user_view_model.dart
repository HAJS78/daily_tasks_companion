import 'package:daily_tasks_companion/features/user/domain/user_preferences_repository.dart';
import 'package:flutter/material.dart';

class UserViewModel extends ChangeNotifier 
{
  static const String guestName = 'Guest';

  final UserPreferencesRepository repository;

  UserViewModel({required this.repository});

  String? _username;
  String? get username => _username;

 

  Future<void> loadUsername() async 
  {
       _username = await repository.getUsername();
       notifyListeners();
  }
  

  Future<void> saveUsername(String name) async 
  {
    final userName = name.isEmpty ? guestName : name;
    await repository.saveUsername(userName);
    _username = userName;
     notifyListeners();
  }
}