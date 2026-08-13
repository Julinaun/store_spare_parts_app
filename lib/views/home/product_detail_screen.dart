import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_project_1/bloc/project_bloc.dart';
import 'package:flutter_project_1/bloc/project_event.dart';
import 'package:flutter_project_1/bloc/project_state.dart';
import 'package:flutter_project_1/model/product_model.dart';
import 'package:flutter_project_1/util/app_text.dart';
import 'package:flutter_project_1/views/cart/cart_screen.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

/// Product Detail screen — recreated from design reference.
/// Drop this into lib/presentation/screens/product_detail_screen.dart
/// (or wherever your Flutter clean-architecture 'presentation' layer lives)
/// and wire `product` up to your existing Product entity / BLoC state.
class ProductDetailScreen extends StatefulWidget {
  final ProductModel product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  String _selectedSize = "";
  String _selectedColor = "";
  bool _isFavorite = false;
  void addCart() {
    int quantity = context.read<ProductBloc>().state.quantity;
    try {
      if (_selectedSize.isEmpty) {
        Get.snackbar("Message", "Pleasse Select Size");
      } else if (_selectedColor.isEmpty) {
        Get.snackbar("Message", "Pleasse Select Color");
      } else {
        context.read<ProductBloc>().add(
          AddCartEvent(
            color: _selectedColor,
            product: widget.product,
            size: _selectedSize,
            quantity: quantity,
          ),
        );
        context.read<ProductBloc>().add(ResetQuantityEvent());
        log(
          "Code : ${widget.product.code}\nSize:${_selectedSize}\nColor:${_selectedColor}\nQuantity : ${quantity}\nPrice : ${widget.product.price}",
        );
      }
    } catch (e) {
      log(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildAppBar(context),
            Expanded(
              child: SingleChildScrollView(
                child: BlocBuilder<ProductBloc, ProductState>(
                  builder: (context, state) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          child: Container(
                            height: 320,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4),
                            ),
                            alignment: Alignment.center,
                            child: Image.network(
                              widget.product.image,
                              fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) => Icon(
                                Icons.image_outlined,
                                size: 64,
                                color: Colors.black26,
                              ),
                            ),
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(top: 20),
                          padding: EdgeInsets.fromLTRB(20, 24, 20, 20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Color(0x14000000),
                                blurRadius: 16,
                                offset: Offset(0, -4),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Text(
                                      widget.product.category,
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: Colors.black54,
                                      ),
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.star,
                                        size: 16,
                                        color: Color(0xFFF5A623),
                                      ),
                                      SizedBox(width: 4),
                                      Text(
                                        widget.product.rate,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              SizedBox(height: 4),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    widget.product.name,
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  BlocBuilder<ProductBloc, ProductState>(
                                    builder: (context, state) {
                                      return Row(
                                        children: [
                                          Container(
                                            padding: EdgeInsets.all(1),
                                            decoration: BoxDecoration(
                                              color: Colors.red,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: GestureDetector(
                                              onTap: () {
                                                context.read<ProductBloc>().add(
                                                  Descrement(),
                                                );
                                              },
                                              child: Icon(
                                                Icons.remove,
                                                color: Colors.white,
                                                size: 20,
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 5),
                                          AppText(
                                            text: context
                                                .read<ProductBloc>()
                                                .state
                                                .quantity
                                                .toString(),
                                            size: 22,
                                          ),
                                          SizedBox(width: 5),
                                          Container(
                                            padding: EdgeInsets.all(1),
                                            decoration: BoxDecoration(
                                              color: Colors.blue,
                                              borderRadius:
                                                  BorderRadius.circular(5 + 5),
                                            ),
                                            child: GestureDetector(
                                              onTap: () {
                                                context.read<ProductBloc>().add(
                                                  Increment(),
                                                );
                                              },
                                              child: Icon(
                                                Icons.add,
                                                color: Colors.white,
                                                size: 20,
                                              ),
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                                ],
                              ),
                              SizedBox(height: 10),
                              Row(
                                children: [
                                  Text(
                                    "\$${widget.product.oldprice.toString()}",
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: Colors.black38,
                                      decoration: TextDecoration.lineThrough,
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    "\$${widget.product.price}",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Color(0xFFE53935),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      "${widget.product.discount.toString()}%",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  Spacer(),
                                  Text(
                                    '100+ Sold',
                                    style: TextStyle(
                                      color: Colors.black45,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 18),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Size',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 15,
                                          ),
                                        ),
                                        SizedBox(height: 10),
                                        Row(
                                          children: widget.product.size
                                              .map(
                                                (item) => Padding(
                                                  padding: EdgeInsets.only(
                                                    right: 10,
                                                  ),
                                                  child: GestureDetector(
                                                    onTap: () {
                                                      setState(() {
                                                        _selectedSize = item;
                                                      });
                                                      log(
                                                        _selectedSize
                                                            .toString(),
                                                      );
                                                    },
                                                    child: Container(
                                                      width: 34,
                                                      height: 34,
                                                      alignment:
                                                          Alignment.center,
                                                      decoration: BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        color:
                                                            _selectedSize ==
                                                                item
                                                            ? Colors.blue
                                                            : Colors.white,
                                                        border: Border.all(
                                                          color: Colors.black26,
                                                        ),
                                                      ),
                                                      child: Text(
                                                        item,
                                                        style: TextStyle(
                                                          color:
                                                              _selectedSize ==
                                                                  item
                                                              ? Colors.white
                                                              : Colors.black87,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontSize: 13,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              )
                                              .toList(),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: 16),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Color',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 15,
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Row(
                                        children: widget.product.color
                                            .map(
                                              (item) => Padding(
                                                padding: EdgeInsets.only(
                                                  left: 8,
                                                ),
                                                child: GestureDetector(
                                                  onTap: () {
                                                    setState(() {
                                                      _selectedColor = item;
                                                    });
                                                  },
                                                  child: Container(
                                                    width: 22,
                                                    height: 22,
                                                    decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      color: _customColor(item),
                                                      border: Border.all(
                                                        color:
                                                            _selectedColor ==
                                                                item
                                                            ? Colors.blue
                                                            : Colors.black,
                                                        width: 2,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            )
                                            .toList(),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              SizedBox(height: 20),
                              Text(
                                'Description',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 18,
                                ),
                              ),
                              SizedBox(height: 8),
                              AppText(
                                text: widget.product.description,
                                maxlin: 10,
                                fontWeight: FontWeight.normal,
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
            _buildBottomBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 0),
      child: Row(
        children: [
          IconButton(
            icon: Icon(Icons.chevron_left, size: 28),
            onPressed: () {
              Get.back();
            },
          ),
          Expanded(
            child: Text(
              'Product Detail',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),
          IconButton(
            icon: Icon(
              _isFavorite ? Icons.favorite : Icons.favorite_border,
              color: _isFavorite ? Colors.redAccent : Colors.black87,
            ),
            onPressed: () => setState(() => _isFavorite = !_isFavorite),
          ),
          BlocBuilder<ProductBloc, ProductState>(
            builder: (context, state) {
              return Stack(
                children: [
                  IconButton(
                    icon: Icon(Icons.shopping_cart_outlined),
                    onPressed: () {
                      Get.to(CartScreen());
                    },
                  ),
                  Positioned(
                    right: 10,
                    top: 3,
                    child: Container(
                      padding: EdgeInsets.all(1),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.blue,
                      ),
                      child: AppText(
                        text: state.cartItem.length.toString(),
                        size: 13,
                        colors: Colors.white,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: EdgeInsets.fromLTRB(20, 12, 20, 16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 16,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () {
                addCart();
              },
              style: OutlinedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 16),
                side: BorderSide(color: Colors.black26),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
              ),
              child: Text(
                'Add Cart',
                style: TextStyle(
                  color: Colors.black87,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          SizedBox(width: 14),
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                Get.to(CartScreen());
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF7C8CE0),
                padding: EdgeInsets.symmetric(vertical: 16),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
              ),
              child: Text(
                'Buy Now',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _customColor(String text) {
    switch (text.toLowerCase()) {
      case "gray":
        {
          return Colors.grey;
        }
      case "red":
        {
          return Colors.red;
        }
      case "black":
        {
          return Colors.black;
        }
      case "brown":
        {
          return Colors.brown;
        }
      case "blue":
        {
          return Colors.blue;
        }
      case "pink":
        {
          return Colors.pink;
        }
    }
    return Colors.white;
  }
}