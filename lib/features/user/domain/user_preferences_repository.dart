abstract class UserPreferencesRepository 
{
  Future<String?> getUsername();
  Future<void> saveUsername(String name);
}