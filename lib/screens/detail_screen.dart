import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/favoris_controller.dart';
import '../controllers/panier_controller.dart';
import '../models/product.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.produit});

  final Product produit;

  @override
  Widget build(BuildContext context) {
    final favoris = Get.find<FavorisController>();
    final panier = Get.find<PanierController>();

    return Scaffold(
      appBar: AppBar(
        title: Text(produit.title, overflow: TextOverflow.ellipsis),
        actions: [
          Obx(() {
            final favori = favoris.estFavori(produit.id);
            return IconButton(
              tooltip: favori ? 'Retirer des favoris' : 'Ajouter aux favoris',
              icon: Icon(
                favori ? Icons.favorite : Icons.favorite_border,
                color: favori ? Colors.red : null,
              ),
              onPressed: () => favoris.basculer(produit.id),
            );
          }),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Image.network(
            produit.image,
            height: 240,
            fit: BoxFit.contain,
            errorBuilder: (c, e, s) => const Icon(Icons.broken_image, size: 64),
          ),
          const SizedBox(height: 16),
          Text(produit.title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(
            '${produit.price.toStringAsFixed(2)} \$',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.star, size: 18, color: Colors.amber),
              const SizedBox(width: 4),
              Text('${produit.rate} · ${produit.category}'),
            ],
          ),
          const SizedBox(height: 12),
          Text(produit.description),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: FilledButton.icon(
            icon: const Icon(Icons.add_shopping_cart),
            label: const Text('Ajouter au panier'),
            onPressed: () {
              panier.ajouter(produit);
              Get.snackbar(
                'Panier',
                'Produit ajouté',
                duration: const Duration(seconds: 1),
                snackPosition: SnackPosition.BOTTOM,
              );
            },
          ),
        ),
      ),
    );
  }
}
