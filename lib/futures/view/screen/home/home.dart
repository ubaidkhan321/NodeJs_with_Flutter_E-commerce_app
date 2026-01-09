import 'package:carousel_slider/carousel_slider.dart';
import 'package:ecommerce_app_withbackends/common/widget/bodybutton.dart';
import 'package:ecommerce_app_withbackends/common/widget/future.category.cart.dart';
import 'package:ecommerce_app_withbackends/constant/assets.dart';
import 'package:ecommerce_app_withbackends/constant/global.Variable.dart';
import 'package:ecommerce_app_withbackends/constant/list.dart';
import 'package:ecommerce_app_withbackends/futures/view/screen/auth/widget/drawer.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sliderHeight = kIsWeb
        ? MediaQuery.of(context).size.height * 0.40
        : MediaQuery.of(context).size.height * 0.18;

    return Scaffold(
      backgroundColor: GloblsVariable.lightGrey,
      appBar: AppBar(
        centerTitle: true,
        title: Image.asset(
          Assets.logo,
          height: 130,
          color: Colors.black,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Column(
            children: [
              SizedBox(
                height: 60,
                child: TextFormField(
                  decoration: const InputDecoration(
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 15, vertical: 18),
                    fillColor: GloblsVariable.lightGrey,
                    filled: true,
                    hintText: "Search products",
                    suffixIcon: Icon(Icons.search),
                    enabledBorder: OutlineInputBorder(
                      borderSide:
                          BorderSide(color: GloblsVariable.accent, width: 2.0),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                          color: GloblsVariable.lightGrey, width: 2.0),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              CarouselSlider.builder(
                itemCount: ListClass.sliderList.length,
                itemBuilder: (context, index, realIndex) {
                  return Container(
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Image.asset(
                      ListClass.sliderList[index],
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  );
                },
                options: CarouselOptions(
                  autoPlayCurve: Curves.fastOutSlowIn,
                  enlargeCenterPage: true,
                  autoPlay: true,
                  viewportFraction: 0.90,
                  height: sliderHeight,
                ),
              ),
              const SizedBox(height: 10),
              kIsWeb
                  ? Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 10,
                      runSpacing: 10,
                      children: List.generate(
                        ListClass.dealImage.length,
                        (index) => bodybutton(
                          color: Colors.white,
                          icon: ListClass.dealImage[index],
                          title: ListClass.dealTitle[index],
                          height: MediaQuery.of(context).size.height * 0.20,
                          width: MediaQuery.of(context).size.width * 0.20,
                        ),
                      ),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: List.generate(
                        ListClass.dealImage.length,
                        (index) => bodybutton(
                          color: Colors.white,
                          icon: ListClass.dealImage[index],
                          title: ListClass.dealTitle[index],
                          height: MediaQuery.of(context).size.height * 0.14,
                          width: MediaQuery.of(context).size.width / 2.4,
                        ),
                      ),
                    ),
              const SizedBox(height: 10),
              CarouselSlider.builder(
                itemCount: ListClass.sliderSecondList.length,
                itemBuilder: (context, index, realIndex) {
                  return Container(
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Image.asset(
                      ListClass.sliderSecondList[index],
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  );
                },
                options: CarouselOptions(
                  autoPlayCurve: Curves.fastOutSlowIn,
                  enlargeCenterPage: true,
                  autoPlay: true,
                  viewportFraction: 0.90,
                  height: sliderHeight,
                ),
              ),
              const SizedBox(height: 10),
              kIsWeb
                  ? Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 10,
                      runSpacing: 10,
                      children: List.generate(
                        ListClass.bodyButtonImage.length,
                        (index) => bodybutton(
                          color: Colors.white,
                          icon: ListClass.bodyButtonImage[index],
                          title: ListClass.bodyButtonTitle[index],
                          height: MediaQuery.of(context).size.height * 0.20,
                          width: MediaQuery.of(context).size.width * 0.20,
                        ),
                      ),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: List.generate(
                        ListClass.bodyButtonImage.length,
                        (index) => bodybutton(
                          color: Colors.white,
                          icon: ListClass.bodyButtonImage[index],
                          title: ListClass.bodyButtonTitle[index],
                          height: MediaQuery.of(context).size.height * 0.14,
                          width: MediaQuery.of(context).size.width / 3.5,
                        ),
                      ),
                    ),
              const SizedBox(
                height: 10.0,
              ),
              kIsWeb
                  ? const Text(
                      "Future Categories",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                    )
                  : const Align(
                      alignment: Alignment.bottomLeft,
                      child: Padding(
                        padding: EdgeInsets.only(left: 8),
                        child: Text(
                          "Future Categories",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      ),
                    ),
              const SizedBox(
                height: 10.0,
              ),
              SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                      children: List.generate(
                    3,
                    (index) => Column(
                      children: [
                        bottombutton(
                          bottomimges:
                              ListClass.futureCategoryListforGirls[index],
                          title:
                              ListClass.futureCategoryListforGirlsTitle[index],
                        ),
                        const SizedBox(height: 10.0),
                        bottombutton(
                          bottomimges:
                              ListClass.futureCategoryListforBoys[index],
                          title:
                              ListClass.futureCategoryListforBoysTitle[index],
                        ),
                      ],
                    ),
                  ).toList())),
            ],
          ),
        ),
      ),
      drawer: const DrawerNavigate(),
    );
  }
}
