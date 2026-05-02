import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:footware_admin/model/product/product.dart';

class HomeController extends GetxController {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  late CollectionReference productsCollection;

  TextEditingController productNameController = TextEditingController();
  TextEditingController productDescriptionController = TextEditingController();
  TextEditingController productImageController = TextEditingController();
  TextEditingController productPriceController = TextEditingController();

  String selectedCategory = "general";
  String selectedBrand = "no brand";
  bool selectedOffer = false;

  List<Product> products = [];

  @override
  void onInit() {
    productsCollection = firestore.collection("products");
    fetchProducts();
    super.onInit();
  }

  addProduct() async {
    try {
      DocumentReference docRef = productsCollection.doc();

      Product product = Product(
        id: docRef.id,
        name: productNameController.text,
        description: productDescriptionController.text,
        category: selectedCategory,
        image: productImageController.text,
        price: double.parse(productPriceController.text),
        brand: selectedBrand,
        offer: selectedOffer,
      );
      await docRef.set(product.toJson());
      Get.snackbar(
        "Success",
        "Product added successfully",
        colorText: Colors.green,
      );
      setValueDefault();
      fetchProducts();
    } catch (e) {
      Get.snackbar(
        "Error",
        "Error adding product: ${e.toString()}",
        colorText: Colors.red,
      );
      print("Error adding product: $e");
    }
  }

  fetchProducts() async {
    try {
      QuerySnapshot productsSnapshot = await productsCollection.get();
      final List<Product> retrievedProducts = productsSnapshot.docs
          .map((doc) => Product.fromJson(doc.data() as Map<String, dynamic>))
          .toList();
      products = retrievedProducts;
      update();
    } catch (e) {
      Get.snackbar(
        "Error",
        "Error fetching products: ${e.toString()}",
        colorText: Colors.red,
      );
    }
  }

  deleteProduct(String id) async {
    try {
      await productsCollection.doc(id).delete();
      Get.snackbar(
        "Success",
        "Product deleted successfully",
        colorText: Colors.green,
      );
      fetchProducts();
    } catch (e) {
      Get.snackbar(
        "Error",
        "Error deleting product: ${e.toString()}",
        colorText: Colors.red,
      );
    }
  }

  setValueDefault() {
    productNameController.clear();
    productDescriptionController.clear();
    productImageController.clear();
    productPriceController.clear();

    selectedCategory = "general";
    selectedBrand = "no brand";
    selectedOffer = false;
    update();
  }
}
