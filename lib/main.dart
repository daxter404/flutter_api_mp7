import 'package:flutter/material.dart';
import 'screens/home.dart';
import 'screens/add_post.dart';
import 'screens/currency.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'API Practice – MP7',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const HomeScreen(),
      routes: {
        '/add': (_) => const AddPostScreen(),
        '/currency': (_) => const CurrencyScreen(),
      },
    );
  }
}
