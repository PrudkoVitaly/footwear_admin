import 'package:flutter/material.dart';
import 'package:footware_admin/controller/home_controller.dart';
import 'package:footware_admin/pages/add_product_page.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(title: Text('Footware Admin'), centerTitle: true),
          body: ListView.builder(
            itemCount: controller.products.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(controller.products[index].name ?? ''),
                subtitle: Text('Price: ${controller.products[index].price}'),
                trailing: IconButton(
                  onPressed: () {
                    controller.deleteProduct(
                      controller.products[index].id ?? '',
                    );
                  },
                  icon: Icon(Icons.delete),
                ),
                onTap: () {},
              );
            },
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              Get.to(() => AddProductPage());
            },
            child: Icon(Icons.add),
          ),
        );
      },
    );
  }
}
