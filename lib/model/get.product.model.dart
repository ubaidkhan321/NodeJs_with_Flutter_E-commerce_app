class GetProducts {
  int? statuscode;
  List<Data>? data;
  String? message;
  bool? success;

  GetProducts({this.statuscode, this.data, this.message, this.success});

  GetProducts.fromJson(Map<String, dynamic> json) {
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
  String? discription;
  List<String>? images;
  int? quantity;
  int? price;
  String? category;
  int? iV;

  Data(
      {this.sId,
      this.name,
      this.email,
      this.discription,
      this.images,
      this.quantity,
      this.price,
      this.category,
      this.iV});

  Data.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    email = json['email'];
    discription = json['discription'];
    images = json['images'].cast<String>();
    quantity = json['quantity'];
    price = json['price'];
    category = json['category'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['name'] = name;
    data['email'] = email;
    data['discription'] = discription;
    data['images'] = images;
    data['quantity'] = quantity;
    data['price'] = price;
    data['category'] = category;
    data['__v'] = iV;
    return data;
  }
}
