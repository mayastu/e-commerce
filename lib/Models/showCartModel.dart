// To parse this JSON data, do
//
//     final showCartModel = showCartModelFromJson(jsonString);

import 'dart:convert';

ShowCartModel showCartModelFromJson(String str) => ShowCartModel.fromJson(json.decode(str));

String showCartModelToJson(ShowCartModel data) => json.encode(data.toJson());

class ShowCartModel {
    bool status;
    int statusCode;
    String message;
    Cart cart;

    ShowCartModel({
        required this.status,
        required this.statusCode,
        required this.message,
        required this.cart,
    });

    factory ShowCartModel.fromJson(Map<String, dynamic> json) => ShowCartModel(
        status: json["status"],
        statusCode: json["status code"],
        message: json["message"],
        cart: Cart.fromJson(json["cart"]),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "status code": statusCode,
        "message": message,
        "cart": cart.toJson(),
    };
}

class Cart {
    int id;
    int userId;
    DateTime createdAt;
    DateTime updatedAt;
    List<Item> items;

    Cart({
        required this.id,
        required this.userId,
        required this.createdAt,
        required this.updatedAt,
        required this.items,
    });

    factory Cart.fromJson(Map<String, dynamic> json) => Cart(
        id: json["id"],
        userId: json["user_id"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        items: List<Item>.from(json["items"].map((x) => Item.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "items": List<dynamic>.from(items.map((x) => x.toJson())),
    };
}

class Item {
    int id;
    int cartId;
    int productId;
    int quantity;
    DateTime createdAt;
    DateTime updatedAt;
    Product product;

    Item({
        required this.id,
        required this.cartId,
        required this.productId,
        required this.quantity,
        required this.createdAt,
        required this.updatedAt,
        required this.product,
    });

    factory Item.fromJson(Map<String, dynamic> json) => Item(
        id: json["id"],
        cartId: json["cart_id"],
        productId: json["product_id"],
        quantity: json["quantity"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        product: Product.fromJson(json["product"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "cart_id": cartId,
        "product_id": productId,
        "quantity": quantity,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "product": product.toJson(),
    };
}

class Product {
    int id;
    String photo;
    int amount;
    int price;
    String active;
    DateTime createdAt;
    DateTime updatedAt;
    int productCategoryId;
    String translatedName;
    String translatedDescription;

    Product({
        required this.id,
        required this.photo,
        required this.amount,
        required this.price,
        required this.active,
        required this.createdAt,
        required this.updatedAt,
        required this.productCategoryId,
        required this.translatedName,
        required this.translatedDescription,
    });

    factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json["id"],
        photo: json["photo"],
        amount: json["amount"],
        price: json["price"],
        active: json["active"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        productCategoryId: json["product_category_id"],
        translatedName: json["translated_name"],
        translatedDescription: json["translated_description"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "photo": photo,
        "amount": amount,
        "price": price,
        "active": active,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "product_category_id": productCategoryId,
        "translated_name": translatedName,
        "translated_description": translatedDescription,
    };
}

