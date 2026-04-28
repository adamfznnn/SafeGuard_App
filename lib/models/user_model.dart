class UserModel {
  final int? id;
  final String username;
  final String password; // Ini akan menyimpan hasil Hashing SHA-256
  final String? photoPath;

  UserModel({
    this.id,
    required this.username,
    required this.password,
    this.photoPath,
  });

  // Konversi dari Map (SQLite) ke Objek Dart
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      username: map['username'],
      password: map['password'],
      photoPath: map['photo_path'],
    );
  }

  // Konversi dari Objek Dart ke Map untuk disimpan di SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'username': username,
      'password': password,
      'photo_path': photoPath,
    };
  }
}
