import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import '../models/task_item.dart';
import '../services/local_storage_service.dart';

class CalendarPage extends StatelessWidget {
  final DateTime selectedDay;
  final DateTime focusedDay;
  final Map<String, List<TaskItem>> tasksByDate;
  final void Function(DateTime selectedDay, DateTime focusedDay) onDaySelected;
  final VoidCallback onOpenTasks;
  final int pendingCount;
  final int completedCount;

  const CalendarPage({
    super.key,
    required this.selectedDay,
    required this.focusedDay,
    required this.tasksByDate,
    required this.onDaySelected,
    required this.onOpenTasks,
    required this.pendingCount,
    required this.completedCount,
  });

  @override
  Widget build(BuildContext context) {
    final total = pendingCount + completedCount;
    final niceDate = DateFormat("dd 'de' MMMM 'de' yyyy", 'pt_BR').format(selectedDay);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 110),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x15000000),
                  blurRadius: 18,
                  offset: Offset(0, 10),
                ),
              ],
            ),
            child: TableCalendar<TaskItem>(
              locale: 'pt_BR',
              firstDay: DateTime.utc(2020, 1, 1),
              lastDay: DateTime.utc(2035, 12, 31),
              focusedDay: focusedDay,
              selectedDayPredicate: (day) => isSameDay(day, selectedDay),
              onDaySelected: onDaySelected,
              calendarFormat: CalendarFormat.month,
              availableCalendarFormats: const {CalendarFormat.month: 'Mês'},
              eventLoader: (day) {
                final key = LocalStorageService.formatDateKey(day);
                return tasksByDate[key] ?? [];
              },
              headerStyle: const HeaderStyle(
                titleCentered: true,
                formatButtonVisible: false,
                leftChevronIcon: Icon(Icons.chevron_left_rounded),
                rightChevronIcon: Icon(Icons.chevron_right_rounded),
                titleTextStyle: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF341A5E),
                ),
              ),
              daysOfWeekStyle: const DaysOfWeekStyle(
                weekdayStyle: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF6842C2),
                ),
                weekendStyle: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: Color(0xFFF107A3),
                ),
              ),
              calendarStyle: CalendarStyle(
                outsideDaysVisible: false,
                defaultDecoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: const Color(0xFFF5F0FF),
                ),
                weekendDecoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: const Color(0xFFFDF0FA),
                ),
                selectedDecoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF7B2FF7), Color(0xFFF107A3)],
                  ),
                ),
                todayDecoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFF7B2FF7), width: 1.5),
                ),
                markerDecoration: const BoxDecoration(
                  color: Color(0xFF1DD3B0),
                  shape: BoxShape.circle,
                ),
                markersMaxCount: 3,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1A103F), Color(0xFF472183)],
              ),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.insights_rounded, color: Colors.white),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        niceDate,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: infoBox(
                        label: 'Pendentes',
                        value: pendingCount.toString(),
                        color: const Color(0xFFFFC857),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: infoBox(
                        label: 'Concluídas',
                        value: completedCount.toString(),
                        color: const Color(0xFF1DD3B0),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: infoBox(
                        label: 'Total',
                        value: total.toString(),
                        color: const Color(0xFFFF66C4),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: onOpenTasks,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF31135E),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    icon: const Icon(Icons.arrow_forward_rounded),
                    label: const Text(
                      'Ver tarefas do dia',
                      style: TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget infoBox({
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.10),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Column(
        children: [
          Container(
            height: 10,
            width: 10,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white70,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
