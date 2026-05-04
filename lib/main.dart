import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/product_bloc.dart';
import 'services/api_service.dart';
import 'screens/product_list_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final ApiService apiService = ApiService();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
  debugShowCheckedModeBanner: false,
  theme: ThemeData(
    scaffoldBackgroundColor: Color(0xFFFEE6E7),
    primaryColor: Color(0xFFD1D873),
    colorScheme: ColorScheme.fromSeed(
      seedColor: Color(0xFFD1D873),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Color(0xFFD1D873),
      foregroundColor: Colors.black,
      elevation: 0,
      centerTitle: true,
    ),
    textTheme: TextTheme(
      titleLarge: TextStyle(fontWeight: FontWeight.bold),
    ),
  ),
  home: BlocProvider(
    create: (_) => ProductBloc(apiService),
    child: ProductListScreen(),
  ),
);
  }
}