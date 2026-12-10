import 'package:intl/intl.dart';
import 'package:flutter_application_2/model/session_model.dart';

String formatDateTimeIntoTime(DateTime dateTime) {
  return DateFormat('h:mm a').format(dateTime);
}

String formatDay(DateTime dateTime) {
  return DateFormat('EEEE, MMMM d').format(dateTime);
}

String formatDateForDatePicker(DateTime dateTime) {
  final DateTime rightNow = DateTime.now();
  final today = DateTime(rightNow.year, rightNow.month, rightNow.day);
  final selectedDay = DateTime(dateTime.year, dateTime.month, dateTime.day);
  if (selectedDay == today) {
    return "Today";
  }
  if (selectedDay == today.add(const Duration(days: 1))) {
    return "Tomorrow";
  }
  return DateFormat("dd/MM/yyyy").format(dateTime);
}

List<Session> getPendingSessions(List<Session> sessionList) {
  return sessionList.where((element) => element.status == "pending").toList();
}

List<Session> getCompletedSessions(List<Session> sessionList) {
  return sessionList.where((element) => element.status == "done").toList();
}

String isMorningOrAfterNoon() {
  final DateTime rightNow = DateTime.now();
  final period = DateFormat('a').format(rightNow);
  return period == "AM" ? "Morning" : "Evening";
}
