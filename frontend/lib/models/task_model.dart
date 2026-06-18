class TaskModel {
  final int? id;
  final String titre;
  final String description;
  final String? dateEcheance;
  final bool terminee;
  final int userId;
  final String? username;

  TaskModel({
    this.id,
    required this.titre,
    required this.description,
    this.dateEcheance,
    this.terminee = false,
    required this.userId,
    this.username,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'],
      titre: json['titre'] ?? '',
      description: json['description'] ?? '',
      dateEcheance: json['dateEcheance'],
      terminee: json['terminee'] ?? false,
      userId: json['userId'] ?? 0,
      username: json['username'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'titre': titre,
      'description': description,
      'dateEcheance': dateEcheance,
      'terminee': terminee,
      'userId': userId,
    };
  }

  TaskModel copyWith({
    int? id,
    String? titre,
    String? description,
    String? dateEcheance,
    bool? terminee,
    int? userId,
    String? username,
  }) {
    return TaskModel(
      id: id ?? this.id,
      titre: titre ?? this.titre,
      description: description ?? this.description,
      dateEcheance: dateEcheance ?? this.dateEcheance,
      terminee: terminee ?? this.terminee,
      userId: userId ?? this.userId,
      username: username ?? this.username,
    );
  }
}