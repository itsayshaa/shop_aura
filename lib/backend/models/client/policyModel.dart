import 'package:flutter/material.dart';

class PolicyModel {
  final String id;
  final String title;
  final String description;
  final String icon;
  final String content;
  final DateTime? updatedAt;

  const PolicyModel({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.content,
    this.updatedAt,
  });

  factory PolicyModel.fromJson(Map<String, dynamic> json) {
    final rawDate = json['updatedAt'] ?? json['updated_at'];

    return PolicyModel(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      icon: json['icon']?.toString() ?? '',
      content: json['content']?.toString() ?? '',
      updatedAt: rawDate != null ? DateTime.tryParse(rawDate.toString()) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "description": description,
      "icon": icon,
      "content": content,
    };
  }

  PolicyModel copyWith({
    String? title,
    String? description,
    String? icon,
    String? content,
  }) {
    return PolicyModel(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      content: content ?? this.content,
      updatedAt: updatedAt,
    );
  }
}

/// Maps a stored icon key (e.g. "privacy", "gavel") to a Material icon.
/// Falls back to a generic document icon when the key is unknown.
class PolicyIconMapper {
  PolicyIconMapper._();

  static const Map<String, IconData> _icons = {
    "terms": Icons.description_outlined,
    "privacy": Icons.privacy_tip_outlined,
    "shipping": Icons.local_shipping_outlined,
    "return": Icons.assignment_return_outlined,
    "refund": Icons.currency_exchange_outlined,
    "payment": Icons.payments_outlined,
    "cookie": Icons.cookie_outlined,
    "security": Icons.security_outlined,
    "contact": Icons.mail_outline_rounded,
    "about": Icons.info_outline_rounded,
    "faq": Icons.help_outline_rounded,
    "gavel": Icons.gavel_outlined,
    "shield": Icons.shield_outlined,
    "lock": Icons.lock_outline_rounded,
    "account": Icons.account_circle_outlined,
    "order": Icons.shopping_bag_outlined,
    "update": Icons.update_outlined,
  };

  static const List<String> keys = [
    "terms",
    "privacy",
    "shipping",
    "return",
    "refund",
    "payment",
    "cookie",
    "security",
    "contact",
    "about",
    "faq",
    "gavel",
    "shield",
    "lock",
    "account",
    "order",
    "update",
  ];

  static IconData iconFor(String key) {
    return _icons[key.toLowerCase().trim()] ?? Icons.description_outlined;
  }

  static String labelFor(String key) {
    if (key.trim().isEmpty) return "Document";
    return key[0].toUpperCase() + key.substring(1);
  }
}