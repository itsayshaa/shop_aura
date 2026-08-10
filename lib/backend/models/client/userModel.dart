class UserModel {
  String? id;
  String name;
  String email;
  String password;
  List<String> address;
  String phone;
  List<String> wishList;
  String profileImage;
  String createdAt;
  String isActive;
  bool isVerified;
  bool isBlocked;
  String role;
  String? department;

  UserModel({
    this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.address,
    required this.phone,
    required this.wishList,
    required this.profileImage,
    required this.isActive,
    required this.isVerified,
    required this.isBlocked,
    required this.createdAt,
    required this.role,
    this.department,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json["_id"]?.toString(),
      name: json["name"] ?? "",
      email: json["email"] ?? "",
      password: json["password"] ?? "",
      address: List<String>.from(json["address"] ?? []),
      phone: json["phone"] ?? "",
      wishList: List<String>.from(json["wishList"] ?? []),
      profileImage: json["profile_image"] ?? "",
      createdAt: json["createdAt"] ?? "",
      isActive: json["isActive"] ?? "",
      isVerified: json["isVerified"] ?? false,
      isBlocked: json["isBlocked"] ?? false,
      role: json["role"] ?? "",
      department: json["department"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) "_id": id,
      "name": name,
      "email": email,
      "password": password,
      "address": address,
      "phone": phone,
      "wishList": wishList,
      "profile_image": profileImage,
      "isActive": isActive,
      "isVerified": isVerified,
      "isBlocked": isBlocked,
      "createdAt": createdAt,
      "role": role,
      "department": department,
    };
  }
}