import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/task_item.dart';

class TasksPage extends StatelessWidget {
  final DateTime selectedDay;
  final List<TaskItem> tasks;
  final Future<void> Function(String id) onToggleTask;
  final Future<void> Function(String id) onRemoveTask;
  final VoidCallback onAddTask;

  const TasksPage({
    super.key,
    required this.selectedDay,
    required this.tasks,
    required this.onToggleTask,
    required this.onRemoveTask,
    required this.onAddTask,
  });

  @override
  Widget build(BuildContext context) {
    final dateText = DateFormat("dd/MM/yyyy", 'pt_BR').format(selectedDay);
    final pending = tasks.where((task) => !task.completed).length;
    final completed = tasks.where((task) => task.completed).length;

    return Padding(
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
                  color: Color(0x14000000),
                  blurRadius: 18,
                  offset: Offset(0, 10),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  height: 54,
                  width: 54,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF7B2FF7), Color(0xFFF107A3)],
                    ),
                  ),
                  child: const Icon(
                    Icons.today_rounded,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Tarefas do dia $dateText',
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 18,
                          color: Color(0xFF281547),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '$pending pendente(s) • $completed concluída(s)',
                        style: const TextStyle(
                          color: Color(0xFF6A5E84),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: onAddTask,
                  style: IconButton.styleFrom(
                    backgroundColor: const Color(0xFFF5F0FF),
                  ),
                  icon: const Icon(
                    Icons.add_rounded,
                    color: Color(0xFF6A11CB),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: tasks.isEmpty
                ? emptyState()
                : ListView.separated(
                    itemCount: tasks.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final task = tasks[index];
                      return Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: task.completed
                                ? const [Color(0xFFEFFFF7), Color(0xFFF3FFFB)]
                                : const [Color(0xFFFFF7FD), Color(0xFFF6F1FF)],
                          ),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: task.completed
                                ? const Color(0xFFB7F0DE)
                                : const Color(0xFFE4D5FF),
                          ),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          leading: InkWell(
                            onTap: () => onToggleTask(task.id),
                            borderRadius: BorderRadius.circular(30),
                            child: Container(
                              height: 42,
                              width: 42,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: task.completed
                                    ? const LinearGradient(
                                        colors: [
                                          Color(0xFF1DD3B0),
                                          Color(0xFF24E5A0),
                                        ],
                                      )
                                    : const LinearGradient(
                                        colors: [
                                          Color(0xFF7B2FF7),
                                          Color(0xFFF107A3),
                                        ],
                                      ),
                              ),
                              child: Icon(
                                task.completed
                                    ? Icons.check_rounded
                                    : Icons.circle_outlined,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          title: Text(
                            task.title,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: const Color(0xFF251340),
                              decoration: task.completed
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                            ),
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text(
                              task.completed ? 'Concluída' : 'Em andamento',
                              style: TextStyle(
                                color: task.completed
                                    ? const Color(0xFF098C74)
                                    : const Color(0xFF8A2BE2),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          trailing: IconButton(
                            onPressed: () => onRemoveTask(task.id),
                            icon: const Icon(
                              Icons.delete_outline_rounded,
                              color: Color(0xFFE63973),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget emptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        boxShadow: const [
          BoxShadow(
            color: Color(0x15000000),
            blurRadius: 18,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 90,
            width: 90,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [Color(0xFF7B2FF7), Color(0xFFF107A3)],
              ),
            ),
            child: const Icon(
              Icons.auto_awesome_outlined,
              color: Colors.white,
              size: 44,
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Nenhuma tarefa por aqui ainda',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: Color(0xFF251340),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Toque em “Nova tarefa” para adicionar uma atividade para este dia.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF6A5E84),
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 18),
          ElevatedButton.icon(
            onPressed: onAddTask,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1A103F),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            icon: const Icon(Icons.add_rounded),
            label: const Text(
              'Adicionar primeira tarefa',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}
