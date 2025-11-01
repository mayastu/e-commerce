// To parse this JSON data, do
//
//     final searchModel = searchModelFromJson(jsonString);

import 'dart:convert';

SearchModel searchModelFromJson(String str) => SearchModel.fromJson(json.decode(str));

String searchModelToJson(SearchModel data) => json.encode(data.toJson());

class SearchModel {
  bool status;
  int statusCode;
  String message;
  Result result;

  SearchModel({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.result,
  });

  factory SearchModel.fromJson(Map<String, dynamic> json) => SearchModel(
    status: json["status"],
    statusCode: json["status code"],
    message: json["message"],
    result: Result.fromJson(json["result"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "status code": statusCode,
    "message": message,
    "result": result.toJson(),
  };
}

class Result {
  List<Vendor> vendors;
  List<Product> products;

  Result({
    required this.vendors,
    required this.products,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
    vendors: List<Vendor>.from(json["vendors"].map((x) => Vendor.fromJson(x))),
    products: List<Product>.from(json["products"].map((x) => Product.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "vendors": List<dynamic>.from(vendors.map((x) => x.toJson())),
    "products": List<dynamic>.from(products.map((x) => x.toJson())),
  };
}

class Product {
  int id;
  String photo;
  int productCategoryId;
  String translatedName;
  String translatedDescription;

  Product({
    required this.id,
    required this.photo,
    required this.productCategoryId,
    required this.translatedName,
    required this.translatedDescription,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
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

class Vendor {
  int id;
  String photo;
  int mainCategoryId;
  String translatedName;

  Vendor({
    required this.id,
    required this.photo,
    required this.mainCategoryId,
    required this.translatedName,
  });

  factory Vendor.fromJson(Map<String, dynamic> json) => Vendor(
    id: json["id"],
    photo: json["photo"],
    mainCategoryId: json["main_category_id"],
    translatedName: json["translated_name"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "photo": photo,
    "main_category_id": mainCategoryId,
    "translated_name": translatedName,
  };
}
