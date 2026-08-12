class CategoryModel {
  String? id;

  String categoriesName;
  List<String> categoriesImage;
  String description;
  String? parentCategories;
  String status;
  String icon;
  DateTime? createdAt;
  DateTime? updatedAt;

  CategoryModel({
    this.id,
    this.icon = "category",
    required this.categoriesName,
    required this.categoriesImage,
    required this.description,
    this.parentCategories,
    required this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json["_id"]?.toString(),

      categoriesName: json["categoryName"] ?? "",

      categoriesImage: json["categoryImage"] != null
          ? List<String>.from(json["categoryImage"])
          : [],

      description: json["description"] ?? "",

      parentCategories: json["parentCategories"]?.toString(),

      icon: json["icons"]?.toString() ?? "category",

      status: json["status"] ?? "",

      createdAt: json["createdAt"] != null
          ? DateTime.parse(json["createdAt"])
          : null,

      updatedAt: json["updatedAt"] != null
          ? DateTime.parse(json["updatedAt"])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "categoryName": categoriesName,
      "categoryImage": categoriesImage,
      "description": description,
      "parentCategories": parentCategories,
      "status": status,
      "icon":icon,
      "createdAt": createdAt?.toIso8601String(),
      "updatedAt": updatedAt?.toIso8601String(),
    };
  }
}