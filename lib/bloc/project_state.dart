import 'package:flutter_project_1/model/cart_model.dart';
import 'package:flutter_project_1/model/product_model.dart';

class ProductState {
  //object show all product
  final List<ProductModel> allProduct;
  //detail Prouct
  final ProductModel? detailproduct;
  //cart
  final List<CartModel> cartItem;
  int quantity;
  double total;
  ProductState({
    required this.allProduct,
    required this.detailproduct,
    required this.cartItem,
    this.quantity = 1,
    this.total = 0.0,
  });
  //create new object by productstate
  factory ProductState.init() {
    return ProductState(
      allProduct: [],
      detailproduct: null,
      cartItem: [],
      quantity: 1,
      total: 0.0,
    );
  }
  //List get name category
  List<String> get category {
    return allProduct.map((item) => item.category).toSet().toList();
  }

  //new object by productstate get some product you want
  ProductState copy({
    List<ProductModel>? allproduct,
    ProductModel? detailProduct,
    List<CartModel>? cartItem,
    int? quantity,
    double? total,
  }) {
    return ProductState(
      allProduct: allproduct ?? this.allProduct,
      detailproduct: detailProduct ?? this.detailproduct,
      cartItem: cartItem ?? this.cartItem,
      quantity: quantity ?? this.quantity,
      total: total ?? this.total,
    );
  }

  //total
  double get gettotal => cartItem.fold(
    0.0,
    (sum, item) => sum += item.quantity * item.product!.price,
  );
  // double testotal(){
  //   double value = 0.0;
  //   for(dynamic item in cartItem){
  //     value +=  item.product.price * item.quantity;
  //   }
  //   return value;
  // }
  double devilery = 2.00;
  double discount() {
    double dis = (gettotal > 60 && gettotal <= 70)
        ? 10
        : (gettotal > 70 && gettotal <= 80)
        ? 15
        : (gettotal > 80 && gettotal <= 90)
        ? 20
        : 25;
    return gettotal * dis / 100;
  }
  //subtotal;
  double subtotal(){
    return gettotal - discount() + devilery;
  }
}