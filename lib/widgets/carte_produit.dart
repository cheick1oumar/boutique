import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/favoris_controller.dart';
import '../controllers/panier_controller.dart';
import '../models/product.dart';
import '../screens/detail_screen.dart';

class CarteProduit extends StatelessWidget {
  const CarteProduit({super.key, required this.produit});

  final Product produit;

  @override
  Widget build(BuildContext context) {
    final favoris = Get.find<FavorisController>();
    final panier = Get.find<PanierController>();

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Get.to(() => DetailScreen(produit: produit)),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              SizedBox(
                width: 72,
                height: 72,
                child: Image.network(
                  produit.image,
                  fit: BoxFit.contain,
                  errorBuilder: (c, e, s) => const Icon(Icons.broken_image),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      produit.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 4),
                    Text(produit.category,
                        style: Theme.of(context).textTheme.bodySmall),
                    const SizedBox(height: 4),
                    Text(
                      '${produit.price.toStringAsFixed(2)} \$',
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Obx(() {
                    final favori = favoris.estFavori(produit.id);
                    return IconButton(
                      tooltip: favori
                          ? 'Retirer des favoris'
                          : 'Ajouter aux favoris',
                      icon: Icon(
                        favori ? Icons.favorite : Icons.favorite_border,
                        color: favori ? Colors.red : null,
                      ),
                      onPressed: () => favoris.basculer(produit.id),
                    );
                  }),
                  IconButton(
                    tooltip: 'Ajouter au panier',
                    icon: const Icon(Icons.add_shopping_cart),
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
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
