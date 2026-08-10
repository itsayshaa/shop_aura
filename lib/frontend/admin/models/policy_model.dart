class PolicyModel {
  final String id;
  final String title;
  final String description;
  final String icon;
  String content;

  PolicyModel({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.content,
  });

  PolicyModel copyWith({
    String? id,
    String? title,
    String? description,
    String? icon,
    String? content,
  }) {
    return PolicyModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      content: content ?? this.content,
    );
  }
}