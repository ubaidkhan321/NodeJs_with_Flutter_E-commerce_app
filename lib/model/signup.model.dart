class SignUpUser {
  int? statuscode;
  List<Data>? data;
  String? message;
  bool? success;

  SignUpUser({this.statuscode, this.data, this.message, this.success});

  SignUpUser.fromJson(Map<String, dynamic> json) {
    statuscode = json['statuscode'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    message = json['message'];
    success = json['success'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['statuscode'] = statuscode;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['message'] = message;
    data['success'] = success;
    return data;
  }
}

class Data {
  String? sId;
  String? name;
  String? email;
  String? address;
  String? type;

  Data({this.sId, this.name, this.email, this.address, this.type});

  Data.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    email = json['email'];
    address = json['address'];
    type = json['type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['name'] = name;
    data['email'] = email;
    data['address'] = address;
    data['type'] = type;
    return data;
  }
}
