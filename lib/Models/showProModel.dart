import 'dart:convert';

ShowProduct showProductFromJson(String str) => ShowProduct.fromJson(json.decode(str));

String showProductToJson(ShowProduct data) => json.encode(data.toJson());

class ShowProduct {
  bool status;
  int statusCode;
  String message;
  List<Product> products;

  ShowProduct({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.products,
  });

  factory ShowProduct.fromJson(Map<String, dynamic> json) => ShowProduct(
    status: json["status"],
    statusCode: json["status code"],
    message: json["message"],
    products: List<Product>.from(json["products"].map((x) => Product.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "status code": statusCode,
    "message": message,
    "products": List<dynamic>.from(products.map((x) => x.toJson())),
  };
}

class Product {
  int id;
  String photo;
  int productCategoryId;
  int isFavorite;
  String translatedName;
  ProductCategory productCategory;

  Product({
    required this.id,
    required this.photo,
    required this.productCategoryId,
    required this.isFavorite,
    required this.translatedName,
    required this.productCategory,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json["id"],
    photo: json["photo"],
    productCategoryId: json["product_category_id"],
    isFavorite: json["is_favorite"],
    translatedName: json["translated_name"],
    productCategory: ProductCategory.fromJson(json["product_category"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "photo": photo,
    "product_category_id": productCategoryId,
    "is_favorite": isFavorite,
    "translated_name": translatedName,
    "product_category": productCategory.toJson(),
  };
}

class ProductCategory {
  int id;
  String translatedName;

  ProductCategory({
    required this.id,
    required this.translatedName,
  });

  factory ProductCategory.fromJson(Map<String, dynamic> json) => ProductCategory(
    id: json["id"],
    translatedName: json["translated_name"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "translated_name": translatedName,
  };
}
