import 'package:flutter/material.dart';

class CategoryIconMapper {
  CategoryIconMapper._();

  static const Map<String, IconData> icons = {
    "electronics": Icons.devices_outlined,
    "fashion": Icons.checkroom_outlined,
    "shoes": Icons.snowshoeing_outlined,
    "beauty": Icons.face_retouching_natural_outlined,
    "home": Icons.home_outlined,
    "grocery": Icons.shopping_basket_outlined,
    "sports": Icons.sports_soccer_outlined,
    "books": Icons.menu_book_outlined,
    "toys": Icons.toys_outlined,
    "mobile": Icons.phone_android_outlined,
    "laptop": Icons.laptop_mac_outlined,
    "watch": Icons.watch_outlined,
    "food": Icons.restaurant_outlined,
    "furniture": Icons.chair_outlined,
    "category": Icons.category_outlined,
  };

  static IconData iconFor(String key) {
    return icons[key.toLowerCase().trim()] ?? Icons.category_outlined;
  }
}