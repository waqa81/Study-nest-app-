import 'dart:convert';

class User {
  final String name;
  final String email;
  final String password;

  const User({
    required this.name,
    required this.email,
    required this.password,
  });

  String toJSON() {
    return jsonEncode({"name": name, "email": email, "password": password});
  }

  static User fromJSON(String userInString) {
    final Map<String, dynamic> userInMap = jsonDecode(userInString);
    return User(
      name: userInMap["name"],
      email: userInMap["email"],
      password: userInMap["password"],
    );
  }
}
