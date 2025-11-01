import 'dart:convert';

AddToCart addToCartFromJson(String str) => AddToCart.fromJson(json.decode(str));

String addToCartToJson(AddToCart data) => json.encode(data.toJson());

class AddToCart {
  bool status;
  int codeStatus;
  String message;
  CartItem cartItem;

  AddToCart({
    required this.status,
    required this.codeStatus,
    required this.message,
    required this.cartItem,
  });

  factory AddToCart.fromJson(Map<String, dynamic> json) => AddToCart(
    status: json["status"],
    codeStatus: json["code status"],
    message: json["message"],
    cartItem: CartItem.fromJson(json["cart_item"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "code status": codeStatus,
    "message": message,
    "cart_item": cartItem.toJson(),
  };
}

class CartItem {
  int productId;
  int quantity;
  int cartId;
  DateTime updatedAt;
  DateTime createdAt;
  int id;

  CartItem({
    required this.productId,
    required this.quantity,
    required this.cartId,
    required this.updatedAt,
    required this.createdAt,
    required this.id,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) => CartItem(
    productId: json["product_id"],
    quantity: json["quantity"],
    cartId: json["cart_id"],
    updatedAt: DateTime.parse(json["updated_at"]),
    createdAt: DateTime.parse(json["created_at"]),
    id: json["id"],
  );

  Map<String, dynamic> toJson() => {
    "product_id": productId,
    "quantity": quantity,
    "cart_id": cartId,
    "updated_at": updatedAt.toIso8601String(),
    "created_at": createdAt.toIso8601String(),
    "id": id,
  };
}
