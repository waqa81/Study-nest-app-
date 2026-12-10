import 'package:flutter/material.dart';
import 'package:flutter_application_2/constants/app_colors.dart';
import 'package:flutter_application_2/model/session_model.dart';
import 'package:flutter_application_2/model/user_model.dart';
import 'package:flutter_application_2/utils/date_time_utils.dart';
import 'package:flutter_application_2/widgets/session_card.dart';
import 'package:flutter_application_2/widgets/stat_pill.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SessionScreen extends StatefulWidget {
  final User user;
  final List<Session> userSessions;
  const SessionScreen({
    super.key,
    required this.user,
    required this.userSessions,
  });

  @override
  State<SessionScreen> createState() => _SessionScreenState();
}

class _SessionScreenState extends State<SessionScreen> {
  bool isLoading = true;
  String renderDesription(String? description) {
    if (description != null && description != "") {
      return description;
    }
    return "No description";
  }

  void updateTasksInMemory() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      "${widget.user.email}Todos",
      widget.userSessions.map((e) {
        return e.toJSON();
      }).toList(),
    );
  }

  void getSavedSessionsInMemory() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final List<String> tasksInMemory =
        prefs.getStringList("${widget.user.email}Todos") ?? [];
    final List<Session> sessions = tasksInMemory
        .map((e) => Session.fromJSON(e))
        .toList();
    setState(() {
      widget.userSessions
        ..clear()
        ..addAll(sessions);
      isLoading = false;
    });
  }

  void _showAddSession() {
    final sh = MediaQuery.of(context).size.height;
    final titleController = TextEditingController();
    final descriptionController = TextEditingController();
    DateTime selectedDate = DateTime.now();
    TimeOfDay selectedTime = TimeOfDay.now();

    void addSession() {
      if (titleController.text.trim().isEmpty) {
        return;
      }
      setState(() {
        widget.userSessions.add(
          Session(
            title: titleController.text,
            dateTime: DateTime(
              selectedDate.year,
              selectedDate.month,
              selectedDate.day,
              selectedTime.hour,
              selectedTime.minute,
            ),
            decription: descriptionController.text.trim().isNotEmpty
                ? descriptionController.text
                : null,
          ),
        );
      });
      updateTasksInMemory();
      Navigator.pop(context);
    }

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: StatefulBuilder(
            builder: (context, setSheetState) {
              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Center(
                      child: Container(
                        width: 38,
                        height: 4,
                        decoration: BoxDecoration(
                          color: AppColors.border,
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'New study session',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.text,
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.close),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    _sheetField(titleController, 'TITLE'),
                    const SizedBox(height: 10),
                    _sheetField(
                      descriptionController,
                      'Description',
                      maxLines: 3,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () async {
                              final date = await showDatePicker(
                                context: context,
                                initialDate: selectedDate,
                                firstDate: DateTime.now(),
                                lastDate: DateTime(2030),
                              );
                              if (date != null) {
                                setSheetState(() => selectedDate = date);
                              }
                            },
                            icon: const Icon(
                              Icons.calendar_month_outlined,
                              size: 15,
                            ),
                            label: Text(
                              formatDateForDatePicker(selectedDate),
                              style: const TextStyle(fontSize: 10),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () async {
                              final time = await showTimePicker(
                                context: context,
                                initialTime: selectedTime,
                              );
                              if (time != null) {
                                setSheetState(() => selectedTime = time);
                              }
                            },
                            icon: const Icon(Icons.access_time, size: 15),
                            label: Text(
                              selectedTime.format(context),
                              style: const TextStyle(fontSize: 10),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: sh * 0.20),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: addSession,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: const Text('Add session'),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _sheetField(
    TextEditingController controller,
    String hint, {
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      style: const TextStyle(fontSize: 12),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(fontSize: 10),
        filled: true,
        fillColor: AppColors.background,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.all(14),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    getSavedSessionsInMemory();
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        backgroundColor: AppColors.bgColor,
        body: Center(child: CircularProgressIndicator()),
      );
    }
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.orange,
        foregroundColor: AppColors.text,
        onPressed: _showAddSession,
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        top: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(
                20,
                MediaQuery.of(context).padding.top + 18,
                20,
                28,
              ),
              decoration: const BoxDecoration(
                gradient: AppColors.gradient,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'StudyNest',
                    style: TextStyle(color: Colors.white70, fontSize: 10),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Hello, ${widget.user.name}!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'You have ${widget.userSessions.length} sessions planned.',
                    style: const TextStyle(color: Colors.white70, fontSize: 11),
                  ),
                ],
              ),
            ),
            Transform.translate(
              offset: const Offset(0, -22),
              child: Row(
                children: [
                  StatPill(
                    value: '${widget.userSessions.length}',
                    label: 'Total',
                  ),
                  StatPill(
                    value: '${getPendingSessions(widget.userSessions).length}',
                    label: 'Pending',
                  ),
                  StatPill(
                    value:
                        '${getCompletedSessions(widget.userSessions).length}',
                    label: 'Done',
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(18, 0, 18, 12),
              child: Text(
                'Upcoming sessions',
                style: TextStyle(
                  color: AppColors.text,
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemBuilder: (context, index) {
                  return SessionCard(
                    icon: Icons.groups_outlined,
                    iconColor: AppColors.green,
                    title: widget.userSessions[index].title,
                    description: renderDesription(
                      widget.userSessions[index].decription,
                    ),
                    date: formatDay(widget.userSessions[index].dateTime),
                    time: formatDateTimeIntoTime(
                      widget.userSessions[index].dateTime,
                    ),
                    status: widget.userSessions[index].status,
                    onChangedCheckBox: (bool? value) {
                      setState(() {
                        if (widget.userSessions[index].status == "pending") {
                          widget.userSessions[index].status = "done";
                        } else {
                          widget.userSessions[index].status = "pending";
                        }
                      });
                      updateTasksInMemory();
                    },
                  );
                },
                itemCount: widget.userSessions.length,
                padding: const EdgeInsets.symmetric(horizontal: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
