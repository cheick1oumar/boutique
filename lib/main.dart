import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'controllers/favoris_controller.dart';
import 'controllers/panier_controller.dart';
import 'controllers/product_controller.dart';
import 'screens/product_list_screen.dart';

void main() {
  runApp(const BoutiqueApp());
}

class BoutiqueApp extends StatelessWidget {
  const BoutiqueApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Boutique',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0175C2)),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0175C2),
          brightness: Brightness.dark,
        ),
      ),
      themeMode: ThemeMode.system,
      // Les controllers sont créés une seule fois et partagés par tous les écrans.
      initialBinding: BindingsBuilder(() {
        Get.put(ProductController());
        Get.put(FavorisController());
        Get.put(PanierController());
      }),
      home: const ProductListScreen(),
    );
  }
}
