class UserModel {
  final int id;
  final String name;
  final String email;
  final DateTime? createdAt;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.createdAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    DateTime? parsedCreatedAt;

    if (json["created_at"] != null) {
      try {
        parsedCreatedAt = DateTime.tryParse(
          json["created_at"].toString(),
        );
      } catch (_) {
        parsedCreatedAt = null;
      }
    }

    return UserModel(
      id: int.parse(json["id"].toString()),
      name: json["name"]?.toString() ?? "",
      email: json["email"]?.toString() ?? "",
      createdAt: parsedCreatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "email": email,
      "created_at": createdAt?.toIso8601String(),
    };
  }
}