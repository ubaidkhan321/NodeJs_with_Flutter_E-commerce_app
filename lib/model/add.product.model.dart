class AddProductModel {
  int? statuscode;
  List<Data>? data;
  String? message;
  bool? success;

  AddProductModel({this.statuscode, this.data, this.message, this.success});

  AddProductModel.fromJson(Map<String, dynamic> json) {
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
  String? name;
  String? email;
  String? discription;
  List<String>? images;
  int? quantity;
  int? price;
  String? category;
  String? sId;
  int? iV;

  Data(
      {this.name,
      this.email,
      this.discription,
      this.images,
      this.quantity,
      this.price,
      this.category,
      this.sId,
      this.iV});

  Data.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    email = json['email'];
    discription = json['discription'];
    images = json['images'].cast<String>();
    quantity = json['quantity'];
    price = json['price'];
    category = json['category'];
    sId = json['_id'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['email'] = email;
    data['discription'] = discription;
    data['images'] = images;
    data['quantity'] = quantity;
    data['price'] = price;
    data['category'] = category;
    data['_id'] = sId;
    data['__v'] = iV;
    return data;
  }
}
