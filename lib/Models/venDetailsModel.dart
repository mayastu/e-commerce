import 'dart:convert';

VenDetailsModel venDetailsModelFromJson(String str) => VenDetailsModel.fromJson(json.decode(str));

String venDetailsModelToJson(VenDetailsModel data) => json.encode(data.toJson());

class VenDetailsModel {
  bool status;
  int statusCode;
  String message;
  Vendor vendor;

  VenDetailsModel({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.vendor,
  });

  factory VenDetailsModel.fromJson(Map<String, dynamic> json) => VenDetailsModel(
    status: json["status"],
    statusCode: json["status code"],
    message: json["message"],
    vendor: Vendor.fromJson(json["vendor"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "status code": statusCode,
    "message": message,
    "vendor": vendor.toJson(),
  };
}

class Vendor {
  int id;
  String mobile;
  dynamic address;
  dynamic longitude;
  dynamic latitude;
  dynamic email;
  String active;
  String photo;
  int mainCategoryId;
  String mainCategory;
  String translatedName;

  Vendor({
    required this.id,
    required this.mobile,
    required this.address,
    required this.longitude,
    required this.latitude,
    required this.email,
    required this.active,
    required this.photo,
    required this.mainCategoryId,
    required this.mainCategory,
    required this.translatedName,
  });

  factory Vendor.fromJson(Map<String, dynamic> json) => Vendor(
    id: json["id"],
    mobile: json["mobile"],
    address: json["address"],
    longitude: json["longitude"],
    latitude: json["latitude"],
    email: json["email"],
    active: json["active"],
    photo: json["photo"],
    mainCategoryId: json["main_category_id"],
    mainCategory: json["mainCategory"],
    translatedName: json["translated_name"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "mobile": mobile,
    "address": address,
    "longitude": longitude,
    "latitude": latitude,
    "email": email,
    "active": active,
    "photo": photo,
    "main_category_id": mainCategoryId,
    "mainCategory": mainCategory,
    "translated_name": translatedName,
  };
}
