import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:provider/provider.dart';
import '../models/task_model.dart';
import '../providers/task_provider.dart';
import '../screens/task_form_screen.dart';

class TaskCard extends StatelessWidget {
  final TaskModel task;
  final int userId;

  const TaskCard({super.key, required this.task, required this.userId});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<TaskProvider>();

    return Slidable(
      endActionPane: ActionPane(
        motion: const DrawerMotion(),
        children: [
          SlidableAction(
            onPressed: (_) => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) =>
                      TaskFormScreen(userId: userId, task: task)),
            ),
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            icon: Icons.edit,
            label: 'Modifier',
            borderRadius:
                const BorderRadius.horizontal(left: Radius.circular(12)),
          ),
          SlidableAction(
            onPressed: (_) async {
              final confirm = await showDialog<bool>(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('Supprimer'),
                  content: const Text(
                      'Voulez-vous supprimer cette tache ?'),
                  actions: [
                    TextButton(
                        onPressed: () =>
                            Navigator.pop(context, false),
                        child: const Text('Annuler')),
                    TextButton(
                        onPressed: () =>
                            Navigator.pop(context, true),
                        child: const Text('Supprimer',
                            style: TextStyle(color: Colors.red))),
                  ],
                ),
              );
              if (confirm == true) await provider.removeTask(task.id!);
            },
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            icon: Icons.delete,
            label: 'Supprimer',
            borderRadius: const BorderRadius.horizontal(
                right: Radius.circular(12)),
          ),
        ],
      ),
      child: Card(
        margin: const EdgeInsets.only(bottom: 12),
        elevation: 3,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: ListTile(
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          leading: GestureDetector(
            onTap: () => provider.toggleTask(task.id!),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: task.terminee
                    ? const Color(0xFF6C63FF)
                    : Colors.transparent,
                border: Border.all(
                    color: const Color(0xFF6C63FF), width: 2),
              ),
              child: task.terminee
                  ? const Icon(Icons.check,
                      color: Colors.white, size: 18)
                  : null,
            ),
          ),
          title: Text(
            task.titre,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              decoration:
                  task.terminee ? TextDecoration.lineThrough : null,
              color: task.terminee ? Colors.grey : Colors.black87,
            ),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (task.description.isNotEmpty)
                Text(task.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.grey)),
              if (task.dateEcheance != null)
                Row(
                  children: [
                    const Icon(Icons.calendar_today,
                        size: 12, color: Color(0xFF6C63FF)),
                    const SizedBox(width: 4),
                    Text(task.dateEcheance!,
                        style: const TextStyle(
                            fontSize: 12, color: Color(0xFF6C63FF))),
                  ],
                ),
            ],
          ),
          trailing: task.terminee
              ? Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                      color: Colors.green.shade100,
                      borderRadius: BorderRadius.circular(8)),
                  child: const Text('Terminee',
                      style:
                          TextStyle(fontSize: 11, color: Colors.green)),
                )
              : null,
        ),
      ),
    );
  }
}