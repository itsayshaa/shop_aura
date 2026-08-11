class PolicyModel {
  final String id;
  final String title;
  final String description;
  final String icon;
  final String content;
  final DateTime? updatedAt;

  PolicyModel({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.content,
    this.updatedAt,
  });

  factory PolicyModel.fromMap(Map<String, dynamic> map) {
    return PolicyModel(
      id: map['id']?.toString() ?? '',
      title: map['title']?.toString() ?? '',
      description: map['description']?.toString() ?? '',
      icon: map['icon']?.toString() ?? '',
      content: map['content']?.toString() ?? '',
      updatedAt: map['updatedAt'] != null
          ? DateTime.tryParse(map['updatedAt'].toString())
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'icon': icon,
      'content': content,
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }
}

