import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_project_1/bloc/project_bloc.dart';
import 'package:flutter_project_1/bloc/project_event.dart';
import 'package:flutter_project_1/bloc/project_state.dart';
import 'package:flutter_project_1/model/cart_model.dart';
import 'package:flutter_project_1/util/app_text.dart';
import 'package:flutter_project_1/views/home/checkout_screen.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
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
        title: Text(
          'Product Cart',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        centerTitle: false,
      ),
      body: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
          return Column(
            children: [
              Expanded(
                child: state.cartItem.isEmpty
                    ? Center(child: AppText(text: "Cart Empty"))
                    : ListView.separated(
                        padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
                        itemCount: state.cartItem.length,
                        separatorBuilder: (_, __) => SizedBox(height: 12),
                        itemBuilder: (context, index) => _CartItemCard(
                          item: state.cartItem[index],
                          onDelete: () {
                            showDialog(
                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                  title: AppText(
                                    text: "Delete Product",
                                    size: 23,
                                  ),
                                  content: AppText(
                                    text: "Are You Sure Want to Delete...?🤔",size: 15,
                                    fontWeight: FontWeight.normal,
                                  ),
                                  actions: [
                                    ElevatedButton(
                                      onPressed: () {
                                        Get.back();
                                      },
                                      child: AppText(text: "Cancel", size: 14),
                                    ),
                                    ElevatedButton(
                                      onPressed: () {
                                        context.read<ProductBloc>().add(
                                          RemoveCartEvent(
                                            cartModel: state.cartItem[index],
                                          ),
                                        );
                                        log(
                                          state.cartItem[index].product!.code
                                              .toString(),
                                        );
                                        Get.back();
                                      },
                                      child: AppText(
                                        text: "Delete",
                                        colors: Colors.red,
                                        size: 14,
                                      ),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          onDescrement: () {
                            context.read<ProductBloc>().add(
                              UpdateQuantityCart(
                                cartModel: state.cartItem[index],
                                quantity: state.cartItem[index].quantity - 1,
                              ),
                            );
                          },
                          onIncrement: () {
                            context.read<ProductBloc>().add(
                              UpdateQuantityCart(
                                cartModel: state.cartItem[index],
                                quantity: state.cartItem[index].quantity + 1,
                              ),
                            );
                          },
                        ),
                      ),
              ),
              _SummarySection(
                total: state.gettotal,
                delivery: state.devilery,
                discount: state.discount(),
                subTotal: state.subtotal(),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _CartItemCard extends StatelessWidget {
  final CartModel item;
  final VoidCallback onDelete;
  final VoidCallback onIncrement;
  final VoidCallback onDescrement;

  _CartItemCard({
    required this.item,
    required this.onDelete,
    required this.onDescrement,
    required this.onIncrement,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Color(0xFFF6F6F8),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 80,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Image.network(item.product!.image),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        item.product!.name,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: onDelete,
                      borderRadius: BorderRadius.circular(20),
                      child: Padding(
                        padding: EdgeInsets.all(4),
                        child: Icon(Icons.delete, color: Colors.red, size: 20),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Text(
                  '\$${item.product!.price}',
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                SizedBox(height: 4),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Size:${item.size!}",
                      style: TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Color:${item.color!}",
                          style: TextStyle(color: Colors.grey, fontSize: 13),
                        ),
                        _QuantityStepper(
                          quantity: item.quantity,
                          onDescrement: onDescrement,
                          onIncrement: onIncrement,
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 6),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuantityStepper extends StatelessWidget {
  final int quantity;
  final VoidCallback onIncrement;
  final VoidCallback onDescrement;

  _QuantityStepper({
    required this.quantity,
    required this.onDescrement,
    required this.onIncrement,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _StepperButton(
            icon: Icons.remove,
            onTap: () {
              onDescrement();
            },
          ),
          SizedBox(
            width: 24,
            child: Text(
              '$quantity',
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          _StepperButton(
            icon: Icons.add,
            onTap: () {
              onIncrement();
            },
          ),
        ],
      ),
    );
  }
}

class _StepperButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  _StepperButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 22,
        height: 22,
        alignment: Alignment.center,
        child: Icon(icon, size: 14, color: Colors.black87),
      ),
    );
  }
}

class _SummarySection extends StatelessWidget {
  double total;
  double discount;
  double delivery;
  double subTotal;
  _SummarySection({
    required this.total,
    required this.discount,
    required this.delivery,
    required this.subTotal,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(20, 16, 20, 24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 12,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        children: [
          _SummaryRow(label: 'Total', value: total),
          SizedBox(height: 6),
          _SummaryRow(label: 'Discount', value: discount),
          SizedBox(height: 6),
          _SummaryRow(label: 'Delivery', value: delivery),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Divider(height: 1),
          ),
          _SummaryRow(label: 'Sub Total', value: subTotal, bold: true),
          SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () {
                Get.to(CheckoutScreen());
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF6C7DEC),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(26),
                ),
                elevation: 0,
              ),
              child: Text(
                'Check Out',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final double value;
  final bool bold;

  _SummaryRow({required this.label, required this.value, this.bold = false});

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: bold ? 16 : 14,
      fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
      color: bold ? Colors.black : Colors.black87,
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: style),
        Text('\$${value.toStringAsFixed(2)}', style: style),
      ],
    );
  }
}