import 'dart:convert';

VendorsModel vendorsModelFromJson(String str) => VendorsModel.fromJson(json.decode(str));

String vendorsModelToJson(VendorsModel data) => json.encode(data.toJson());

class VendorsModel {
  bool status;
  int statusCode;
  String message;
  List<Vendor> vendors;

  VendorsModel({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.vendors,
  });

  factory VendorsModel.fromJson(Map<String, dynamic> json) => VendorsModel(
    status: json["status"],
    statusCode: json["status code"],
    message: json["message"],
    vendors: List<Vendor>.from(json["vendors"].map((x) => Vendor.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "status code": statusCode,
    "message": message,
    "vendors": List<dynamic>.from(vendors.map((x) => x.toJson())),
  };
}

class Vendor {
  int id;
  String photo;
  int mainCategoryId;
  String translatedName;
  MainCategory mainCategory;

  Vendor({
    required this.id,
    required this.photo,
    required this.mainCategoryId,
    required this.translatedName,
    required this.mainCategory,
  });

  factory Vendor.fromJson(Map<String, dynamic> json) => Vendor(
    id: json["id"],
    photo: json["photo"],
    mainCategoryId: json["main_category_id"],
    translatedName: json["translated_name"],
    mainCategory: MainCategory.fromJson(json["main_category"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "photo": photo,
    "main_category_id": mainCategoryId,
    "translated_name": translatedName,
    "main_category": mainCategory.toJson(),
  };
}

class MainCategory {
  int id;
  String translatedName;

  MainCategory({
    required this.id,
    required this.translatedName,
  });

  factory MainCategory.fromJson(Map<String, dynamic> json) => MainCategory(
    id: json["id"],
    translatedName: json["translated_name"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "translated_name": translatedName,
  };
}
