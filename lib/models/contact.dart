class Contact {
  const Contact({
    this.id,
    this.userId = '',
    required this.name,
    required this.phone,
    required this.createdAt,
  });

  final int? id;
  final String userId;
  final String name;
  final String phone;
  final DateTime createdAt;

  Contact copyWith({
    int? id,
    String? userId,
    String? name,
    String? phone,
    DateTime? createdAt,
  }) {
    return Contact(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'user_id': userId,
      'name': name,
      'phone': phone,
      'email': '',
      'note': '',
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory Contact.fromMap(Map<String, Object?> map) {
    return Contact(
      id: map['id'] as int?,
      userId: map['user_id'] as String? ?? '',
      name: map['name'] as String? ?? '',
      phone: map['phone'] as String? ?? '',
      createdAt:
          DateTime.tryParse(map['created_at'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}
