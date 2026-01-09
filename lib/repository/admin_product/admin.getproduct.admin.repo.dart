import 'package:ecommerce_app_withbackends/constant/global.dart';
import 'package:ecommerce_app_withbackends/data/network/base_api.services.dart';
import 'package:ecommerce_app_withbackends/data/network/network_api.services.dart';
import 'package:ecommerce_app_withbackends/model/get.product.model.dart';
import 'package:flutter/foundation.dart';

class GetProductForAdminRepo {
  static String getproduct = Globals.GETPRODUCT;
  static BaseApiServices apiServices = NetworkApiServices();
  static Future<GetProducts> getProductRepo() async {
    try {
      final response = await apiServices.postApi(
        getproduct,
        {},
      );

      return GetProducts.fromJson(response);
    } catch (e) {
      if (kDebugMode) {
        print(e.toString());
      }
      rethrow;
    }
  }
}
