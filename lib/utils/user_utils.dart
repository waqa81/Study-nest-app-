import 'package:flutter_application_2/data/user_data.dart';
import 'package:flutter_application_2/model/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

User? findUser({required String email}) {
  for (var user in users) {
    if (user.email.toLowerCase() == email.toLowerCase()) {
      return user;
    }
  }
  return null;
}

Future<List<User>> getSavedUsersInMemory() async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final List<String> usersInMemory = prefs.getStringList("users") ?? [];
  return usersInMemory.map((i) => User.fromJSON(i)).toList();
}
