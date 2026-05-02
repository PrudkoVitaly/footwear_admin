import 'package:flutter/material.dart';
import 'package:footware_admin/controller/home_controller.dart';
import 'package:footware_admin/widgets/drop_down_button.dart';
import 'package:get/get.dart';

class AddProductPage extends StatelessWidget {
  const AddProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(title: Text('Add Product'), centerTitle: true),
          body: SingleChildScrollView(
            child: Container(
              margin: EdgeInsets.all(10),
              width: double.maxFinite,
              child: Column(
                children: [
                  Text(
                    'Add New Product',
                    style: TextStyle(
                      fontSize: 30,
                      color: Colors.indigoAccent,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextField(
                    controller: controller.productNameController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      labelText: 'Product Name',
                      hintText: 'Enter Your Product Name',
                    ),
                  ),
                  SizedBox(height: 10),
                  TextField(
                    controller: controller.productDescriptionController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      labelText: 'Product Description',
                      hintText: 'Enter Your Product Description',
                    ),
                    maxLines: 4,
                  ),
                  SizedBox(height: 10),
                  TextField(
                    controller: controller.productImageController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      labelText: 'Image Url',
                      hintText: 'Enter Your Image Url',
                    ),
                  ),
                  SizedBox(height: 10),
                  TextField(
                    controller: controller.productPriceController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      labelText: 'Product Price',
                      hintText: 'Enter Your Product Price',
                    ),
                  ),
                  SizedBox(),
                  Row(
                    children: [
                      Flexible(
                        child: DropDownButton(
                          items: [
                            "Boots",
                            "Shoes",
                            "Beach Shoes",
                            "High Heels",
                          ],
                          selectedItemText: controller.selectedCategory,
                          onSelected: (selectedValue) {
                            controller.selectedCategory =
                                selectedValue ?? "general";
                            controller.update();
                          },
                        ),
                      ),
                      SizedBox(width: 10),
                      Flexible(
                        child: DropDownButton(
                          items: ["Puma", "Scetchers", "Adidas", "Clarks"],
                          selectedItemText: controller.selectedBrand,
                          onSelected: (selectedValue) {
                            controller.selectedBrand =
                                selectedValue ?? "no brand";
                            controller.update();
                          },
                        ),
                      ),
                    ],
                  ),
                  Text("Offer Product"),
                  DropDownButton(
                    items: ["true", "false"],
                    selectedItemText: controller.selectedOffer ? "Yes" : "No",
                    onSelected: (selectedValue) {
                      controller.selectedOffer =
                          bool.tryParse(selectedValue ?? "false") ?? false;
                      controller.update();
                    },
                  ),
                  ElevatedButton(
                    onPressed: () {
                      controller.addProduct();
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigoAccent,
                      foregroundColor: Colors.white,
                    ),
                    child: Text("Add Product"),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
