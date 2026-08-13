
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';
// NOTE: confirm these two exports actually define `ProductBloc` /
// `ProductState`. Files named `project_bloc.dart` / `project_state.dart`
// usually export `ProjectBloc` / `ProjectState` instead — if so, swap
// every `ProductBloc`/`ProductState` below for `ProjectBloc`/`ProjectState`.
import 'package:flutter_project_1/bloc/project_bloc.dart';
import 'package:flutter_project_1/bloc/project_state.dart';
import 'package:flutter_project_1/util/app_text.dart';
import 'package:flutter_project_1/views/home/widget/build_location_bar.dart';
import 'package:flutter_project_1/views/home/widget/product_grid.dart';
 
class HomePage extends StatefulWidget {
  const HomePage({super.key});
 
  @override
  State<HomePage> createState() => _HomePageState();
}
 
class _HomePageState extends State<HomePage> {
  final List banner = [
    "assets/image/banner.jpg",
    "assets/image/banner1.jpg",
    "assets/image/banner2.jpg",
  ];
  int currencPage = 0;
 
   @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: SafeArea(
        top: false,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 12),
                    BuildLocationBar(),
                    SizedBox(height: 16),
                    _buildBanner(),
                    SizedBox(height: 24),
                    AppText(text: "Popular Brand", size: 22),
                    SizedBox(height: 12),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(child: _buildBrandRow()),
            SliverToBoxAdapter(child: SizedBox(height: 15)),
            ProductGrid(),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      leading: Padding(
        padding: EdgeInsets.all(10),
        child: Image.asset(
          'assets/images/logo.png',
          errorBuilder: (_, __, ___) =>
              Icon(Icons.storefront, color: Colors.deepOrange),
        ),
      ),
      title: Text(
        'SHOPPING',
        style: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.bold,
          fontSize: 20,
          letterSpacing: 0.5,
        ),
      ),
      actions: [
        IconButton(
          icon: Icon(Icons.search, color: Colors.black),
          onPressed: () {},
        ),
        IconButton(
          icon: Icon(Icons.shopping_cart_outlined, color: Colors.black),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildBanner() {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: ImageSlideshow(
            indicatorColor: Colors.transparent,
            indicatorBackgroundColor: Colors.transparent,
            onPageChanged: (value) {
              setState(() {
                currencPage = value;
              });
            },
            autoPlayInterval: 3000,
            isLoop: true,
            children: banner
                .map((path) => Image.asset(path, fit: BoxFit.cover))
                .toList(),
          ),
        ),
        DotsIndicator(
          dotsCount: banner.length,
          position: currencPage.toDouble(),
          decorator: DotsDecorator(
            size: Size.square(9.0),
            activeSize: Size(18.0, 9.0),
            activeShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5.0),
            ),
          ),
        ),
      ],
    );
  }
}

Widget _buildBrandRow() {
  return BlocBuilder<ProductBloc, ProductState>(
    builder: (context, state) {
      return SizedBox(
        height: 50,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: 16),
          itemCount: state.category.length,
          itemBuilder: (context, index) {
            final cateories = state.category[index];
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.blueAccent,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: AppText(text: cateories, colors: Colors.white),
              ),
            );
          },
        ),
      );
    },
  );
}