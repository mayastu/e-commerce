import 'dart:convert';

FavModel favModelFromJson(String str) => FavModel.fromJson(json.decode(str));

String favModelToJson(FavModel data) => json.encode(data.toJson());

class FavModel {
  bool status;
  int statusCode;
  String message;
  List<Favorite> favorites;

  FavModel({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.favorites,
  });

  factory FavModel.fromJson(Map<String, dynamic> json) => FavModel(
    status: json["status"],
    statusCode: json["status code"],
    message: json["message"],
    favorites: List<Favorite>.from(json["favorites"].map((x) => Favorite.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "status code": statusCode,
    "message": message,
    "favorites": List<dynamic>.from(favorites.map((x) => x.toJson())),
  };
}

class Favorite {
  int id;
  int productId;
  String name;
  String photo;
  String description;

  Favorite({
    required this.id,
    required this.productId,
    required this.name,
    required this.photo,
    required this.description,
  });

  factory Favorite.fromJson(Map<String, dynamic> json) => Favorite(
    id: json["id"],
    productId: json["product_id"],
    name: json["name"],
    photo: json["photo"],
    description: json["description"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "product_id": productId,
    "name": name,
    "photo": photo,
    "description": description,
  };
}
