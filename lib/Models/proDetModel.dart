import 'dart:convert';

ProductDetsModel productDetsModelFromJson(String str) => ProductDetsModel.fromJson(json.decode(str));

String productDetsModelToJson(ProductDetsModel data) => json.encode(data.toJson());

class ProductDetsModel {
  bool status;
  int statusCode;
  String message;
  Products products;

  ProductDetsModel({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.products,
  });

  factory ProductDetsModel.fromJson(Map<String, dynamic> json) => ProductDetsModel(
    status: json["status"],
    statusCode: json["status code"],
    message: json["message"],
    products: Products.fromJson(json["products"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "status code": statusCode,
    "message": message,
    "products": products.toJson(),
  };
}

class Products {
  int id;
  String photo;
  int amount;
  int price;
  String active;
  int productCategoryId;
  String productCategory;
  String vendor;
  String mainCategory;
  String translatedName;
  String translatedDescription;

  Products({
    required this.id,
    required this.photo,
    required this.amount,
    required this.price,
    required this.active,
    required this.productCategoryId,
    required this.productCategory,
    required this.vendor,
    required this.mainCategory,
    required this.translatedName,
    required this.translatedDescription,
  });

  factory Products.fromJson(Map<String, dynamic> json) => Products(
    id: json["id"],
    photo: json["photo"],
    amount: json["amount"],
    price: json["price"],
    active: json["active"],
    productCategoryId: json["product_category_id"],
    productCategory: json["productCategory"],
    vendor: json["vendor"],
    mainCategory: json["mainCategory"],
    translatedName: json["translated_name"],
    translatedDescription: json["translated_description"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "photo": photo,
    "amount": amount,
    "price": price,
    "active": active,
    "product_category_id": productCategoryId,
    "productCategory": productCategory,
    "vendor": vendor,
    "mainCategory": mainCategory,
    "translated_name": translatedName,
    "translated_description": translatedDescription,
  };
}
