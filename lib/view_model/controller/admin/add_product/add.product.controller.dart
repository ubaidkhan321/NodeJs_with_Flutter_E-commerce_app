// ignore_for_file: depend_on_referenced_packages

import 'dart:async';
import 'dart:io';
import 'package:cloudinary_public/cloudinary_public.dart';
import 'package:ecommerce_app_withbackends/constant/utils.dart';
import 'package:ecommerce_app_withbackends/model/add.product.model.dart';
import 'package:ecommerce_app_withbackends/repository/admin_product/admin.product.repo.dart';
import 'package:ecommerce_app_withbackends/view_model/controller/session/session.controller.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

class AddproductController extends ChangeNotifier {
  List<dynamic> images = [];
  List<Data> product = [];
  bool isloading = false;
  String token = '';
  String email = '';
  final TextEditingController productName = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final addProductFormKey = GlobalKey<FormState>();
  final TextEditingController quantityController = TextEditingController();
  final CloudinaryPublic cloudinaryPublic =
      CloudinaryPublic('dpumfjc6d', 'amazonproduct');

  Future<List<String>?> uploadCloudinary({
    required String folderName,
    required List<dynamic> images,
  }) async {
    try {
      List<String> imageUrl = [];

      for (var img in images) {
        CloudinaryResponse res;

        if (kIsWeb) {
          Uint8List bytes = img;

          final tempDir = await getTemporaryDirectory();
          final file = File(
              '${tempDir.path}/${DateTime.now().millisecondsSinceEpoch}.jpg');
          await file.writeAsBytes(bytes);

          res = await cloudinaryPublic.uploadFile(
            CloudinaryFile.fromFile(
              file.path,
              folder: 'ecommerce/$folderName',
            ),
          );
        } else {
          res = await cloudinaryPublic.uploadFile(
            CloudinaryFile.fromFile(
              img.path,
              folder: 'ecommerce/$folderName',
            ),
          );
        }

        imageUrl.add(res.secureUrl);
      }

      return imageUrl;
    } catch (e) {
      debugPrint("Cloudinary upload error: $e");
      return null;
    }
  }

  List<String> productCategories = [
    "Clothes",
    "Shoes",
    "Bag",
    "Headphone",
    "Computer",
    "Bike",
    "Car",
    "Medicine",
    "Jym",
  ];
  String _selectedCategory = "Clothes";
  String get selectedCategory => _selectedCategory;

  void setCategory(String newCategory) {
    _selectedCategory = newCategory;
    notifyListeners();
  }

  void setLoading(bool value) {
    isloading = value;
    notifyListeners();
  }

  Future<List<dynamic>> pickImages() async {
    List<dynamic> pickedImages = [];

    try {
      var file = await FilePicker.platform.pickFiles(
        type: FileType.image,
        allowMultiple: true,
        withData: true,
      );

      if (file != null) {
        for (var element in file.files) {
          if (kIsWeb) {
            pickedImages.add(element.bytes);
          } else {
            pickedImages.add(File(element.path!));
          }
        }
      }
    } catch (e) {
      debugPrint(e.toString());
    }

    return pickedImages;
  }

  void selectImages() async {
    var res = await pickImages();
    images = res;
    notifyListeners();
  }

  Future<AddProductModel?> addProduct({
    required String? name,
    required String? email,
    required String? discription,
    required List<dynamic> images,
    required int? price,
    required int? quantity,
    required String? category,
    required String? token,
    required String? folderName,
  }) async {
    try {
      setLoading(true);

      List<String>? uploadedUrls = await uploadCloudinary(
        images: images,
        folderName: "$folderName",
      );

      if (uploadedUrls == null || uploadedUrls.isEmpty) {
        setLoading(false);
        throw Exception("Image upload failed. Please try again.");
      } else {
        if (kDebugMode) {
          print("images $uploadedUrls");
        }
      }

      AddProductModel result = await ADDProductRepo.addProductRepo(
          name: name ?? '',
          email: email ?? '',
          discription: discription ?? '',
          image: uploadedUrls,
          price: price ?? 1,
          quantity: quantity ?? 0,
          category: category ?? "",
          token: token ?? "");

      if (result.success == true) {
        product = result.data!;
        showToastMessage("Product Add Successfully");
      }

      setLoading(false);
      return result;
    } catch (e) {
      setLoading(false);
      debugPrint("AddProduct error: $e");
      rethrow;
    }
  }

  String? validator(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName cannot be empty';
    }
    return null;
  }

  Future clearField() async {
    productName.clear();
    email = '';
    descriptionController.clear();
    priceController.clear();
    quantityController.clear();
    images.clear();
    notifyListeners();
  }

  Future accessToken() async {
    final session = SessionController.instance;
    await session.loadSession();
    if (session.token!.isNotEmpty) {
      token = session.token!;
      email = session.email!;
      if (kDebugMode) {
        print("AccessToken $token");
        print("email $email");
      }
    }
  }
}
