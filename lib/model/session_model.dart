import 'dart:convert';

class Session {
  String title;
  String? decription;
  DateTime dateTime;
  String status;

  Session({
    required this.title,
    this.decription,
    required this.dateTime,
    String? status,
  }) : status = status ?? "pending";

  String toJSON() {
    return jsonEncode({
      "title": title,
      "decription": decription,
      "day": dateTime.toString(),
      "status": status,
    });
  }

  factory Session.fromJSON(String sessionString) {
    final Map<String, dynamic> sessionInMap = jsonDecode(sessionString);
    return Session(
      title: sessionInMap["title"],
      decription: sessionInMap["decription"],
      dateTime: DateTime.parse(sessionInMap["dateTime"] ?? sessionInMap["day"]),
      status: sessionInMap["status"],
    );
  }
}
