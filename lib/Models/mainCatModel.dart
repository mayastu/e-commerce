// To parse this JSON data, do
//
//     final mainCatModel = mainCatModelFromJson(jsonString);

import 'dart:convert';

MainCatModel mainCatModelFromJson(String str) => MainCatModel.fromJson(json.decode(str));

String mainCatModelToJson(MainCatModel data) => json.encode(data.toJson());

class MainCatModel {
  bool status;
  int statusCode;
  String message;
  List<MainCategory> mainCategories;

  MainCatModel({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.mainCategories,
  });

  factory MainCatModel.fromJson(Map<String, dynamic> json) => MainCatModel(
    status: json["status"],
    statusCode: json["status code"],
    message: json["message"],
    mainCategories: List<MainCategory>.from(json["mainCategories"].map((x) => MainCategory.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "status code": statusCode,
    "message": message,
    "mainCategories": List<dynamic>.from(mainCategories.map((x) => x.toJson())),
  };
}

class MainCategory {
  int id;
  dynamic slug;
  String photo;
  String active;
  String translatedName;

  MainCategory({
    required this.id,
    required this.slug,
    required this.photo,
    required this.active,
    required this.translatedName,
  });

  factory MainCategory.fromJson(Map<String, dynamic> json) => MainCategory(
    id: json["id"],
    slug: json["slug"],
    photo: json["photo"],
    active: json["active"],
    translatedName: json["translated_name"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "slug": slug,
    "photo": photo,
    "active": active,
    "translated_name": translatedName,
  };
}
