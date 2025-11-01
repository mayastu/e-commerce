// To parse this JSON data, do
//
//     final searchhProductsModel = searchhProductsModelFromJson(jsonString);

import 'dart:convert';

SearchhProductsModel searchhProductsModelFromJson(String str) => SearchhProductsModel.fromJson(json.decode(str));

String searchhProductsModelToJson(SearchhProductsModel data) => json.encode(data.toJson());

class SearchhProductsModel {
  bool status;
  int statusCode;
  String message;
  List<Result> result;

  SearchhProductsModel({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.result,
  });

  factory SearchhProductsModel.fromJson(Map<String, dynamic> json) => SearchhProductsModel(
    status: json["status"],
    statusCode: json["status code"],
    message: json["message"],
    result: List<Result>.from(json["result"].map((x) => Result.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "status code": statusCode,
    "message": message,
    "result": List<dynamic>.from(result.map((x) => x.toJson())),
  };
}

class Result {
  int id;
  String photo;
  int productCategoryId;
  String translatedName;
  dynamic translatedDescription;

  Result({
    required this.id,
    required this.photo,
    required this.productCategoryId,
    required this.translatedName,
    required this.translatedDescription,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
    id: json["id"],
    photo: json["photo"],
    productCategoryId: json["product_category_id"],
    translatedName: json["translated_name"],
    translatedDescription: json["translated_description"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "photo": photo,
    "product_category_id": productCategoryId,
    "translated_name": translatedName,
    "translated_description": translatedDescription,
  };
}
