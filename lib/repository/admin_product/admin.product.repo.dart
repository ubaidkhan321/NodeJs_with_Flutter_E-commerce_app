import 'package:ecommerce_app_withbackends/constant/global.dart';
import 'package:ecommerce_app_withbackends/data/network/base_api.services.dart';
import 'package:ecommerce_app_withbackends/data/network/network_api.services.dart';
import 'package:ecommerce_app_withbackends/model/add.product.model.dart';
import 'package:flutter/foundation.dart';

class ADDProductRepo {
  static String addProductUrl = Globals.ADDPRODUCT;
  static BaseApiServices apiServices = NetworkApiServices();

  static Future<AddProductModel> addProductRepo({
    required String name,
    required String email,
    required String discription,
    required List<String> image,
    required int price,
    required int quantity,
    required String category,
    required String token,
  }) async {
    try {
      final response = await apiServices.postApi(
          addProductUrl,
          {
            "name": name,
            "email": email,
            "discription": discription,
            "images": image,
            "quantity": quantity,
            "price": price,
            "category": category
          },
          token: token);

      return AddProductModel.fromJson(response);
    } catch (e) {
      if (kDebugMode) {
        print(e.toString());
      }
      rethrow;
    }
  }
}
