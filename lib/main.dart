import 'package:flutter/material.dart';
import 'package:online_image_classification/ui/home_page.dart';
import 'package:online_image_classification/data/model/food.dart';
import 'package:online_image_classification/static/navigation_route.dart';
import 'package:online_image_classification/ui/detail_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: NavigationRoute.mainRoute.name,
      routes: {
        NavigationRoute.mainRoute.name: (context) => const HomePage(),
        NavigationRoute.detailRoute.name: (context) => DetailPage(
          food: ModalRoute.of(context)?.settings.arguments as Food,
        ),
      },
    );
  }
}
