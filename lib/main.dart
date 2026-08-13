import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_project_1/bloc/project_bloc.dart';
import 'package:flutter_project_1/bloc/project_event.dart';
import 'package:flutter_project_1/main_home_page.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProductBloc()..add(LoadProduct()),
      child: GetMaterialApp(
        debugShowCheckedModeBanner: false,
        home: MainHomePage(),
      ),
    );
  }
}