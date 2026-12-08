class UserModel {
  final int? id;
  final String nama;
  final String email;
  final String noWhatsapp;
  final String alamat;
  final String? role;

  UserModel({
    this.id,
    required this.nama,
    required this.email,
    required this.noWhatsapp,
    required this.alamat,
    this.role,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id']?.toString() ?? ''),
      nama: (json['name'] ?? json['nama'] ?? '').toString(),
      email: (json['email'] ?? '').toString(),
      noWhatsapp: (json['whatsapp'] ?? json['noWhatsapp'] ?? '').toString(),
      alamat: (json['address'] ?? json['alamat'] ?? '').toString(),
      role: json['role']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': nama,
      'email': email,
      'whatsapp': noWhatsapp,
      'address': alamat,
      'role': role,
    };
  }
}
