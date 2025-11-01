// To parse this JSON data, do
//
//     final searchhVendors = searchhVendorsFromJson(jsonString);

import 'dart:convert';

SearchhVendors searchhVendorsFromJson(String str) => SearchhVendors.fromJson(json.decode(str));

String searchhVendorsToJson(SearchhVendors data) => json.encode(data.toJson());

class SearchhVendors {
  bool status;
  int statusCode;
  String message;
  List<Result> result;

  SearchhVendors({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.result,
  });

  factory SearchhVendors.fromJson(Map<String, dynamic> json) => SearchhVendors(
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
  int mainCategoryId;
  String translatedName;

  Result({
    required this.id,
    required this.photo,
    required this.mainCategoryId,
    required this.translatedName,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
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
