import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../services/api_service.dart';

class TaskProvider extends ChangeNotifier {
  List<TaskModel> _tasks = [];
  List<TaskModel> _allTasks = [];
  bool _isLoading = false;
  String? _error;

  List<TaskModel> get tasks => _tasks;
  List<TaskModel> get allTasks => _allTasks;
  bool get isLoading => _isLoading;
  String? get error => _error;

  List<TaskModel> get pendingTasks =>
      _tasks.where((t) => !t.terminee).toList();
  List<TaskModel> get doneTasks =>
      _tasks.where((t) => t.terminee).toList();

  Future<void> loadTasks(int userId) async {
    _isLoading = true;
    notifyListeners();
    try {
      _tasks = await ApiService.getTasksByUser(userId);
    } catch (e) {
      _error = e.toString();
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadAllTasks() async {
    _isLoading = true;
    notifyListeners();
    try {
      _allTasks = await ApiService.getAllTasks();
    } catch (e) {
      _error = e.toString();
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addTask(TaskModel task) async {
    final newTask = await ApiService.createTask(task);
    _tasks.add(newTask);
    notifyListeners();
  }

  Future<void> editTask(int id, TaskModel task) async {
    final updated = await ApiService.updateTask(id, task);
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index != -1) _tasks[index] = updated;
    notifyListeners();
  }

  Future<void> removeTask(int id) async {
    await ApiService.deleteTask(id);
    _tasks.removeWhere((t) => t.id == id);
    notifyListeners();
  }

  Future<void> toggleTask(int id) async {
    final updated = await ApiService.toggleTask(id);
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index != -1) _tasks[index] = updated;
    notifyListeners();
  }
}