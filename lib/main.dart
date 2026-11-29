import 'package:flutter/material.dart';

import 'data/sample_product.dart';
import 'models/product.dart';
import 'catalog_page.dart';
import 'product_detail_page.dart';

void main() {
  runApp(const MotoVaultApp());
}

class MotoVaultApp extends StatefulWidget {
  const MotoVaultApp({super.key});

  @override
  State<MotoVaultApp> createState() => _MotoVaultAppState();
}

class _MotoVaultAppState extends State<MotoVaultApp> {
  ThemeMode _themeMode = ThemeMode.light;

  final Color _seedColor = const Color(0xFFD32F2F);

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  void _openProduct(Product product) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => ProductDetailPage(product: product),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MotoVault',

      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _seedColor,
          brightness: Brightness.light,
        ),
      ),

      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _seedColor,
          brightness: Brightness.dark,
        ),
      ),

      themeMode: _themeMode,

      home: CatalogPage(
        items: sampleProducts,
        onToggleTheme: _toggleTheme,
        isDark: _themeMode == ThemeMode.dark,
        onProductTap: _openProduct,
      ),
    );
  }
}