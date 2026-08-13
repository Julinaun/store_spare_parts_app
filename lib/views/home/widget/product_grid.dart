import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_project_1/bloc/project_bloc.dart';
import 'package:flutter_project_1/bloc/project_state.dart';
import 'package:flutter_project_1/util/app_text.dart';
import 'package:flutter_project_1/views/home/product_detail_screen.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

 
class ProductGrid extends StatelessWidget {
  const ProductGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductBloc, ProductState>(
      builder: (context, state) {
        return SliverAnimatedGrid(
          initialItemCount: state.allProduct.length,
          itemBuilder: (context, index, animation) {
            final product = state.allProduct[index];
            return Card(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(5.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        Image.network(
                          height: 170,
                          width: double.infinity,
                          fit: BoxFit.contain,
                          product.image,
                        ),
                        Positioned(
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              vertical: 2,
                              horizontal: 10,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: AppText(
                              text: "${product.discount.toString()}%",
                              size: 14,
                              colors: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    AppText(text: product.name),
                    Row(
                      children: [
                        Icon(Icons.star, size: 18, color: Colors.amber),
                        AppText(
                          text: product.rate,
                          colors: const Color.fromARGB(255, 120, 120, 120),
                          size: 16,
                        ),
                        AppText(
                          text: "   View(${product.view})",
                          size: 16,
                          colors: const Color.fromARGB(255, 120, 120, 120),
                        ),
                      ],
                    ),
                    // SizedBox(height: 5),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppText(
                          text: "\$${(product.price.toString())}",
                          colors: Colors.blue,
                          fontWeight: FontWeight.bold,
                        ),
                        Container(
                          padding: EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 167, 118, 101),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(10),
                              bottomRight: Radius.circular(10),
                            ),
                          ),
                          child: GestureDetector(
                            onTap: () {
                              Get.to(ProductDetailScreen(product: product,));
                            },
                            child: Icon(Icons.add, color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 0.7,
          ),
        );
      },
    );
  }
}