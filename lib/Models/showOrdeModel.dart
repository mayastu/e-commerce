import 'dart:convert';

ShowOrderModel showOrderModelFromJson(String str) => ShowOrderModel.fromJson(json.decode(str));

String showOrderModelToJson(ShowOrderModel data) => json.encode(data.toJson());

class ShowOrderModel {
    bool status;
    int statusCode;
    String message;
    List<Order> orders;

    ShowOrderModel({
        required this.status,
        required this.statusCode,
        required this.message,
        required this.orders,
    });

    factory ShowOrderModel.fromJson(Map<String, dynamic> json) => ShowOrderModel(
        status: json["status"],
        statusCode: json["status code"],
        message: json["message"],
        orders: List<Order>.from(json["orders"].map((x) => Order.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "status code": statusCode,
        "message": message,
        "orders": List<dynamic>.from(orders.map((x) => x.toJson())),
    };
}

class Order {
    int id;
    int userId;
    int totalPrice;
    DateTime createdAt;
    DateTime updatedAt;
    String translatedStatus;
    List<Item> items;

    Order({
        required this.id,
        required this.userId,
        required this.totalPrice,
        required this.createdAt,
        required this.updatedAt,
        required this.translatedStatus,
        required this.items,
    });

    factory Order.fromJson(Map<String, dynamic> json) => Order(
        id: json["id"],
        userId: json["user_id"],
        totalPrice: json["total_price"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        translatedStatus: json["translatedStatus"],
        items: List<Item>.from(json["items"].map((x) => Item.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "total_price": totalPrice,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "translatedStatus": translatedStatus,
        "items": List<dynamic>.from(items.map((x) => x.toJson())),
    };
}

class Item {
    int id;
    int orderId;
    int productId;
    int quantity;
    int price;
    DateTime createdAt;
    DateTime updatedAt;
    Product product;

    Item({
        required this.id,
        required this.orderId,
        required this.productId,
        required this.quantity,
        required this.price,
        required this.createdAt,
        required this.updatedAt,
        required this.product,
    });

    factory Item.fromJson(Map<String, dynamic> json) => Item(
        id: json["id"],
        orderId: json["order_id"],
        productId: json["product_id"],
        quantity: json["quantity"],
        price: json["price"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        product: Product.fromJson(json["product"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "order_id": orderId,
        "product_id": productId,
        "quantity": quantity,
        "price": price,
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
