// ignore_for_file: use_build_context_synchronously

import 'dart:typed_data';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:ecommerce_app_withbackends/common/widget/custom.button.dart';
import 'package:ecommerce_app_withbackends/common/widget/textformfield.dart';
import 'package:ecommerce_app_withbackends/constant/global.Variable.dart';
import 'package:ecommerce_app_withbackends/constant/utils.dart';
import 'package:ecommerce_app_withbackends/view_model/controller/admin/add_product/add.product.controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddProduct extends StatefulWidget {
  const AddProduct({super.key});

  @override
  State<AddProduct> createState() => _AddProductState();
}

class _AddProductState extends State<AddProduct> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      final controller =
          Provider.of<AddproductController>(context, listen: false);
      controller.accessToken();
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller =
        Provider.of<AddproductController>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Product"),
        backgroundColor: GloblsVariable.accent,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Form(
          key: controller.addProductFormKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Column(
              children: [
                const SizedBox(height: 20),
                Consumer<AddproductController>(
                  builder: (context, controller, _) {
                    return controller.images.isNotEmpty
                        ? CarouselSlider(
                            items: controller.images.map((img) {
                              return Builder(
                                builder: (BuildContext context) {
                                  if (img is Uint8List) {
                                    return Image.memory(
                                      img,
                                      fit: BoxFit.cover,
                                      height: 200,
                                    );
                                  } else {
                                    // Mobile (File)
                                    return Image.file(
                                      img,
                                      fit: BoxFit.cover,
                                      height: 200,
                                    );
                                  }
                                },
                              );
                            }).toList(),
                            options: CarouselOptions(
                              viewportFraction: 1,
                              height: 200,
                            ),
                          )
                        : GestureDetector(
                            onTap: controller.selectImages,
                            child: DottedBorder(
                              borderType: BorderType.RRect,
                              radius: const Radius.circular(10),
                              dashPattern: const [10, 4],
                              strokeCap: StrokeCap.round,
                              child: Container(
                                width: double.infinity,
                                height: 150,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(
                                      Icons.folder_open,
                                      size: 40,
                                    ),
                                    const SizedBox(height: 15),
                                    Text(
                                      'Select Product Images',
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: Colors.grey.shade400,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                  },
                ),
                const SizedBox(
                  height: 10.0,
                ),
                CustomTextFormField(
                  controller: controller.productName,
                  hinttext: 'Product Name',
                  validator: (value) {
                    return controller.validator(value, 'Product Name');
                  },
                ),
                const SizedBox(height: 10),
                CustomTextFormField(
                  controller: controller.descriptionController,
                  hinttext: 'Description',
                  maxline: 7,
                  validator: (value) {
                    return controller.validator(value, 'Description');
                  },
                ),
                const SizedBox(height: 10),
                CustomTextFormField(
                  controller: controller.priceController,
                  hinttext: 'Price',
                  validator: (value) {
                    return controller.validator(value, 'Price');
                  },
                ),
                const SizedBox(height: 10),
                CustomTextFormField(
                  validator: (value) {
                    return controller.validator(value, 'Quantity');
                  },
                  controller: controller.quantityController,
                  hinttext: 'Quantity',
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: Consumer<AddproductController>(
                    builder: (context, value, child) {
                      return DropdownButton(
                        value: value.selectedCategory,
                        icon: const Icon(Icons.keyboard_arrow_down),
                        items: value.productCategories.map((String item) {
                          return DropdownMenuItem(
                            value: item,
                            child: Text(item),
                          );
                        }).toList(),
                        onChanged: (String? newVal) {
                          setState(() {
                            if (newVal != null) {
                              value.setCategory(newVal);
                            }
                          });
                        },
                      );
                    },
                  ),
                ),
                const SizedBox(height: 10),
                Consumer<AddproductController>(
                  builder: (context, controller, _) {
                    return CustomButton(
                      isLoading: controller.isloading,
                      onTap: () async {
                        if (controller.addProductFormKey.currentState!
                            .validate()) {
                          try {
                            await controller.addProduct(
                              name: controller.productName.text,
                              email: controller.email,
                              discription:
                                  controller.descriptionController.text,
                              images: controller.images,
                              price: int.parse(controller.priceController.text),
                              quantity:
                                  int.parse(controller.quantityController.text),
                              category: controller.selectedCategory,
                              token: controller.token,
                              folderName: controller.selectedCategory,
                            );
                            controller.clearField();
                            Navigator.pop(context);
                          } catch (e) {
                            showToastMessage("Error uploading product: $e");
                          }
                        }
                      },
                      buttonColor: GloblsVariable.accent,
                      buttonText: 'Add Product',
                      sizeWidth: double.infinity,
                    );
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
