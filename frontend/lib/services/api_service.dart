import 'dart:convert';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;
import '../models/task_model.dart';
import '../models/user_model.dart';

class ApiService {
  // Détection dynamique de l'URL du serveur
  static String get baseUrl {
    if (kIsWeb) {
      return 'http://localhost:8080/api';
    } else if (Platform.isAndroid) {
      return 'http://10.0.2.2:8080/api';
    }
    return 'http://localhost:8080/api';
  }

  // ======== AUTH ========
  static Future<UserModel> login(String email, String password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );
    if (res.statusCode == 200) {
      return UserModel.fromJson(jsonDecode(res.body));
    }
    throw Exception(jsonDecode(res.body)['error'] ?? 'Erreur de connexion');
  }

  static Future<UserModel> register(
      String username, String email, String password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/auth/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'username': username,
        'email': email,
        'password': password
      }),
    );
    if (res.statusCode == 200) {
      return UserModel.fromJson(jsonDecode(res.body));
    }
    throw Exception(
        jsonDecode(res.body)['error'] ?? 'Erreur inscription');
  }

  // ======== TASKS ========
  static Future<List<TaskModel>> getTasksByUser(int userId) async {
    final res = await http.get(Uri.parse('$baseUrl/tasks/user/$userId'));
    if (res.statusCode == 200) {
      List data = jsonDecode(res.body);
      return data.map((e) => TaskModel.fromJson(e)).toList();
    }
    throw Exception('Erreur chargement taches');
  }

  static Future<List<TaskModel>> getAllTasks() async {
    final res = await http.get(Uri.parse('$baseUrl/tasks'));
    if (res.statusCode == 200) {
      List data = jsonDecode(res.body);
      return data.map((e) => TaskModel.fromJson(e)).toList();
    }
    throw Exception('Erreur');
  }

  static Future<TaskModel> createTask(TaskModel task) async {
    final res = await http.post(
      Uri.parse('$baseUrl/tasks'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(task.toJson()),
    );
    if (res.statusCode == 200) {
      return TaskModel.fromJson(jsonDecode(res.body));
    }
    throw Exception('Erreur creation tache');
  }

  static Future<TaskModel> updateTask(int id, TaskModel task) async {
    final res = await http.put(
      Uri.parse('$baseUrl/tasks/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(task.toJson()),
    );
    if (res.statusCode == 200) {
      return TaskModel.fromJson(jsonDecode(res.body));
    }
    throw Exception('Erreur modification tache');
  }

  static Future<void> deleteTask(int id) async {
    await http.delete(Uri.parse('$baseUrl/tasks/$id'));
  }

  static Future<TaskModel> toggleTask(int id) async {
    final res = await http.patch(Uri.parse('$baseUrl/tasks/$id/toggle'));
    if (res.statusCode == 200) {
      return TaskModel.fromJson(jsonDecode(res.body));
    }
    throw Exception('Erreur toggle');
  }

  // ======== USERS ========
  static Future<List<UserModel>> getAllUsers() async {
    final res = await http.get(Uri.parse('$baseUrl/users'));
    if (res.statusCode == 200) {
      List data = jsonDecode(res.body);
      return data.map((e) => UserModel.fromJson(e)).toList();
    }
    throw Exception('Erreur');
  }
}