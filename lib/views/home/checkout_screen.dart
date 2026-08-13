import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_project_1/bloc/project_bloc.dart';
import 'package:flutter_project_1/bloc/project_state.dart';
import 'package:flutter_project_1/util/app_text.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  bool selectAddress = false;
  bool selectDelivery = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.chevron_left, size: 28),
        ),
        title: BlocBuilder<ProductBloc, ProductState>(
          builder: (context, state) {
            return Text(
              'Check Out(${state.cartItem.length})',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
            );
          },
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: BlocBuilder<ProductBloc, ProductState>(
            builder: (context, state) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(text: "Order Summary", colors: Colors.grey),
                  SizedBox(height: 8),
                  SizedBox(
                    height: 220,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: state.cartItem.length,
                      itemBuilder: (context, index) {
                        final item = state.cartItem[index];
                        return Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: Container(
                            width: 150,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(color: Colors.grey),
                            ),

                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Center(
                                    child: Image.network(
                                      height: 100,
                                      width: 100,
                                      fit: BoxFit.contain,
                                      item.product!.image,
                                    ),
                                  ),
                                  AppText(
                                    text: item.product!.name,
                                    size: 14,
                                    maxlin: 2,
                                    colors: const Color.fromARGB(
                                      255,
                                      72,
                                      72,
                                      72,
                                    ),
                                  ),
                                  AppText(
                                    text: "Size: ${item.size}",
                                    size: 14,
                                    maxlin: 2,
                                    colors: Colors.grey,
                                  ),
                                  AppText(
                                    text: "Color:${item.color}",
                                    size: 14,
                                    maxlin: 2,
                                    colors: Colors.grey,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      AppText(
                                        text: "Quantity:${item.quantity}",
                                        size: 14,
                                        maxlin: 2,
                                        colors: Colors.grey,
                                      ),
                                      AppText(
                                        text: "\$${item.product!.price}",
                                        size: 14,
                                        maxlin: 2,
                                        colors: Colors.grey,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 8),
                  AppText(
                    text: "Devilery Address",
                    colors: const Color.fromARGB(255, 97, 95, 95),
                  ),
                  SizedBox(height: 8),
                  Container(
                    padding: EdgeInsets.all(10),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 50),
                          child: AppText(text: "Username", colors: Colors.grey),
                        ),
                        Row(
                          children: [
                            Radio(
                              value: selectAddress,
                              onChanged: (value) {
                                setState(() {
                                  selectAddress = !value!;
                                  log(value.toString());
                                });
                              },
                            ),
                            Expanded(
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  AppText(
                                    text: "098765445",
                                    colors: Colors.grey,
                                  ),
                                  IconButton(
                                    onPressed: () {},
                                    icon: Icon(Icons.arrow_forward_ios),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 50),
                          child: AppText(
                            text: "Phnom Penh",
                            colors: Colors.grey,
                          ),
                        ),
                        Divider(),
                        Row(
                          children: [
                            Radio(
                              value: selectDelivery,
                              onChanged: (value) {
                                selectDelivery = !value!;
                              },
                            ),
                            ClipRRect(
                              borderRadius: BorderRadiusGeometry.circular(30),
                              child: Image.network(
                                height: 45,
                                "https://media.licdn.com/dms/image/v2/C560BAQF5cqxbWJwkiw/company-logo_200_200/company-logo_200_200/0/1668481368707?e=2147483647&v=beta&t=fp14DmZ9wE1XShcKZttIgkt3ZSWe7prxK1ra5LB_QW0",
                              ),
                            ),
                            SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppText(
                                  text: "Phnom Penh",
                                  colors: Colors.grey,
                                ),
                                AppText(text: "1-2Day", colors: Colors.grey),
                              ],
                            ),
                            Spacer(),
                            Row(
                              children: [
                                AppText(text: "Change", colors: Colors.grey),
                                IconButton(
                                  onPressed: () {},
                                  icon: Icon(Icons.arrow_forward_ios),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}