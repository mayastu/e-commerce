import 'dart:convert';

SwitchLang switchLangFromJson(String str) => SwitchLang.fromJson(json.decode(str));

String switchLangToJson(SwitchLang data) => json.encode(data.toJson());

class SwitchLang {
  bool status;
  int statusCode;
  String message;

  SwitchLang({
    required this.status,
    required this.statusCode,
    required this.message,
  });

  factory SwitchLang.fromJson(Map<String, dynamic> json) => SwitchLang(
    status: json["status"],
    statusCode: json["status code"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "status code": statusCode,
    "message": message,
  };
}
