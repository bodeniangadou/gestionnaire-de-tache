import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../models/task_model.dart';
import '../services/api_service.dart';

class OtherUsersScreen extends StatefulWidget {
  const OtherUsersScreen({super.key});

  @override
  State<OtherUsersScreen> createState() => _OtherUsersScreenState();
}

class _OtherUsersScreenState extends State<OtherUsersScreen> {
  List<UserModel> _users = [];
  Map<int, List<TaskModel>> _userTasks = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final users = await ApiService.getAllUsers();
      final allTasks = await ApiService.getAllTasks();
      final Map<int, List<TaskModel>> map = {};
      for (var t in allTasks) {
        map.putIfAbsent(t.userId, () => []).add(t);
      }
      setState(() {
        _users = users;
        _userTasks = map;
        _loading = false;
      });
    } catch (e) {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Taches des autres utilisateurs'),
        backgroundColor: const Color(0xFF6C63FF),
        foregroundColor: Colors.white,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: _users.length,
              padding: const EdgeInsets.all(12),
              itemBuilder: (context, i) {
                final user = _users[i];
                final tasks = _userTasks[user.id] ?? [];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  child: ExpansionTile(
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFF6C63FF),
                      child: Text(
                        user.username[0].toUpperCase(),
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    title: Text(user.username,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold)),
                    subtitle: Text('${tasks.length} tache(s)'),
                    children: tasks
                        .map((t) => ListTile(
                              leading: Icon(
                                t.terminee
                                    ? Icons.check_circle
                                    : Icons.radio_button_unchecked,
                                color: t.terminee
                                    ? Colors.green
                                    : Colors.orange,
                              ),
                              title: Text(t.titre),
                              subtitle: Text(t.description),
                            ))
                        .toList(),
                  ),
                );
              },
            ),
    );
  }
}