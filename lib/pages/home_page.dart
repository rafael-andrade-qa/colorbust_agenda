import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/task_item.dart';
import '../services/local_storage_service.dart';
import '../widgets/add_task_dialog.dart';
import 'auth_page.dart';
import 'calendar_page.dart';
import 'tasks_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Map<String, dynamic>? user;
  Map<String, List<TaskItem>> tasksByDate = {};

  DateTime selectedDay = DateTime.now();
  DateTime focusedDay = DateTime.now();

  int currentIndex = 0;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final savedUser = await LocalStorageService.getUser();
    final savedTasks = await LocalStorageService.getTasksByDate();

    if (!mounted) return;

    setState(() {
      user = savedUser;
      tasksByDate = savedTasks;
      loading = false;
    });
  }

  Future<void> saveTasks() async {
    await LocalStorageService.saveTasksByDate(tasksByDate);
    if (!mounted) return;
    setState(() {});
  }

  String get selectedKey => LocalStorageService.formatDateKey(selectedDay);

  List<TaskItem> get sortedTasks {
    final list = List<TaskItem>.from(tasksByDate[selectedKey] ?? []);

    list.sort((a, b) {
      if (a.completed != b.completed) {
        return a.completed ? 1 : -1;
      }
      return a.title.toLowerCase().compareTo(b.title.toLowerCase());
    });

    return list;
  }

  Future<void> addTask(String title) async {
    final cleanTitle = title.trim();
    if (cleanTitle.isEmpty) {
      return;
    }

    final currentList = List<TaskItem>.from(tasksByDate[selectedKey] ?? []);

    currentList.add(
      TaskItem(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: cleanTitle,
        completed: false,
      ),
    );

    tasksByDate[selectedKey] = currentList;
    await saveTasks();
  }

  Future<void> toggleTask(String id) async {
    final currentList = List<TaskItem>.from(tasksByDate[selectedKey] ?? []);
    final index = currentList.indexWhere((task) => task.id == id);

    if (index == -1) {
      return;
    }

    currentList[index] = currentList[index].copyWith(
      completed: !currentList[index].completed,
    );

    tasksByDate[selectedKey] = currentList;
    await saveTasks();
  }

  Future<void> removeTask(String id) async {
    final currentList = List<TaskItem>.from(tasksByDate[selectedKey] ?? []);
    currentList.removeWhere((task) => task.id == id);
    tasksByDate[selectedKey] = currentList;
    await saveTasks();
  }

  Future<void> openAddTaskDialog() async {
    final value = await showDialog<String>(
      context: context,
      builder: (_) => const AddTaskDialog(),
    );

    if (value != null && value.trim().isNotEmpty) {
      await addTask(value);
    }
  }

  int pendingCountForDay(DateTime day) {
    final key = LocalStorageService.formatDateKey(day);
    final list = tasksByDate[key] ?? [];
    return list.where((task) => !task.completed).length;
  }

  int completedCountForDay(DateTime day) {
    final key = LocalStorageService.formatDateKey(day);
    final list = tasksByDate[key] ?? [];
    return list.where((task) => task.completed).length;
  }

  Future<void> logout() async {
    await LocalStorageService.logout();

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const AuthPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final topName = user?['name'] ?? 'Aluno';
    final topRa = user?['ra'] ?? '---';
    final formattedDay = DateFormat("dd 'de' MMMM", 'pt_BR').format(selectedDay);

    return Scaffold(
      floatingActionButton: currentIndex == 1
          ? FloatingActionButton.extended(
              onPressed: openAddTaskDialog,
              backgroundColor: const Color(0xFF7B2FF7),
              foregroundColor: Colors.white,
              icon: const Icon(Icons.add_rounded),
              label: const Text(
                'Nova tarefa',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            )
          : null,
      bottomNavigationBar: Container(
        margin: const EdgeInsets.fromLTRB(18, 0, 18, 18),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFF1D1635),
          borderRadius: BorderRadius.circular(28),
          boxShadow: const [
            BoxShadow(
              color: Color(0x22000000),
              blurRadius: 18,
              offset: Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: bottomItem(
                selected: currentIndex == 0,
                icon: Icons.calendar_month_rounded,
                text: 'Calendário',
                onTap: () {
                  setState(() {
                    currentIndex = 0;
                  });
                },
              ),
            ),
            Expanded(
              child: bottomItem(
                selected: currentIndex == 1,
                icon: Icons.checklist_rounded,
                text: 'Tarefas',
                onTap: () {
                  setState(() {
                    currentIndex = 1;
                  });
                },
              ),
            ),
          ],
        ),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Stack(
              children: [
                Positioned(
                  top: -120,
                  right: -80,
                  child: backgroundCircle(const Color(0x339D4EDD), 230),
                ),
                Positioned(
                  top: 180,
                  left: -60,
                  child: backgroundCircle(const Color(0x33FF4D8D), 160),
                ),
                SafeArea(
                  child: Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFF29104A),
                              Color(0xFF7B2FF7),
                              Color(0xFFF107A3),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x25000000),
                              blurRadius: 18,
                              offset: Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Bem-vindo, $topName!',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 24,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        'RA: $topRa',
                                        style: const TextStyle(
                                          color: Colors.white70,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  onPressed: logout,
                                  style: IconButton.styleFrom(
                                    backgroundColor: Colors.white.withOpacity(0.15),
                                  ),
                                  icon: const Icon(
                                    Icons.logout_rounded,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.14),
                                borderRadius: BorderRadius.circular(22),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.auto_awesome_rounded,
                                    color: Colors.white,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      'Dia selecionado: $formattedDay',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    '${sortedTasks.length} tarefa(s)',
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 250),
                          child: currentIndex == 0
                              ? CalendarPage(
                                  key: const ValueKey('calendar_page'),
                                  selectedDay: selectedDay,
                                  focusedDay: focusedDay,
                                  tasksByDate: tasksByDate,
                                  onDaySelected: (selected, focused) {
                                    setState(() {
                                      selectedDay = selected;
                                      focusedDay = focused;
                                    });
                                  },
                                  onOpenTasks: () {
                                    setState(() {
                                      currentIndex = 1;
                                    });
                                  },
                                  pendingCount: pendingCountForDay(selectedDay),
                                  completedCount: completedCountForDay(selectedDay),
                                )
                              : TasksPage(
                                  key: const ValueKey('tasks_page'),
                                  selectedDay: selectedDay,
                                  tasks: sortedTasks,
                                  onToggleTask: toggleTask,
                                  onRemoveTask: removeTask,
                                  onAddTask: openAddTaskDialog,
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

  Widget bottomItem({
    required bool selected,
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 240),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: selected
              ? const LinearGradient(
                  colors: [Color(0xFF7B2FF7), Color(0xFFF107A3)],
                )
              : null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(height: 4),
            Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget backgroundCircle(Color color, double size) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}
