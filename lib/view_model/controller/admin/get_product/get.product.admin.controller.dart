import 'package:ecommerce_app_withbackends/model/get.product.model.dart';
import 'package:ecommerce_app_withbackends/repository/admin_product/admin.getproduct.admin.repo.dart';
import 'package:flutter/material.dart';

class GetProductForAdmin extends ChangeNotifier {
  List<Data>? getProduct;
  Future<GetProducts> getProductForAdmin() async {
    GetProducts response = await GetProductForAdminRepo.getProductRepo();
    if (response.statuscode == 200) {
      getProduct = response.data ?? [];
      notifyListeners();
    }
    return response;
  }
}
