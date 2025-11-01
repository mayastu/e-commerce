import 'dart:convert';

ProfileModel profileModelFromJson(String str) => ProfileModel.fromJson(json.decode(str));

String profileModelToJson(ProfileModel data) => json.encode(data.toJson());

class ProfileModel {
  bool status;
  int statusCode;
  String message;
  Profile profile;

  ProfileModel({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.profile,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) => ProfileModel(
    status: json["status"],
    statusCode: json["status code"],
    message: json["message"],
    profile: Profile.fromJson(json["profile"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "status code": statusCode,
    "message": message,
    "profile": profile.toJson(),
  };
}

class Profile {
  int id;
  String firstName;
  String lastName;
  dynamic email;
  dynamic emailVerifiedAt;
  dynamic photo;
  dynamic address;
  dynamic longitude;
  dynamic latitude;
  int userId;
  String mobile;

  Profile({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.emailVerifiedAt,
    required this.photo,
    required this.address,
    required this.longitude,
    required this.latitude,
    required this.userId,
    required this.mobile,
  });

  factory Profile.fromJson(Map<String, dynamic> json) => Profile(
    id: json["id"],
    firstName: json["firstName"],
    lastName: json["lastName"],
    email: json["email"],
    emailVerifiedAt: json["email_verified_at"],
    photo: json["photo"],
    address: json["address"],
    longitude: json["longitude"],
    latitude: json["latitude"],
    userId: json["user_id"],
    mobile: json["mobile"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "firstName": firstName,
    "lastName": lastName,
    "email": email,
    "email_verified_at": emailVerifiedAt,
    "photo": photo,
    "address": address,
    "longitude": longitude,
    "latitude": latitude,
    "user_id": userId,
    "mobile": mobile,
  };
}
