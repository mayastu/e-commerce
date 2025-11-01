import 'dart:convert';

CategoryModel categoryModelFromJson(String str) => CategoryModel.fromJson(json.decode(str));

String categoryModelToJson(CategoryModel data) => json.encode(data.toJson());

class CategoryModel {
  bool status;
  int statusCode;
  String message;
  List<ProductCategory> productCategories;

  CategoryModel({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.productCategories,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) => CategoryModel(
    status: json["status"],
    statusCode: json["status code"],
    message: json["message"],
    productCategories: List<ProductCategory>.from(json["productCategories"].map((x) => ProductCategory.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "status code": statusCode,
    "message": message,
    "productCategories": List<dynamic>.from(productCategories.map((x) => x.toJson())),
  };
}

class ProductCategory {
  int id;
  dynamic slug;
  String photo;
  String translatedName;

  ProductCategory({
    required this.id,
    required this.slug,
    required this.photo,
    required this.translatedName,
  });

  factory ProductCategory.fromJson(Map<String, dynamic> json) => ProductCategory(
    id: json["id"],
    slug: json["slug"],
    photo: json["photo"],
    translatedName: json["translated_name"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "slug": slug,
    "photo": photo,
    "translated_name": translatedName,
  };
}
