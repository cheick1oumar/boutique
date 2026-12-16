import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/panier_controller.dart';

class PanierScreen extends StatelessWidget {
  const PanierScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final panier = Get.find<PanierController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Mon panier')),
      body: Obx(() {
        if (panier.lignes.isEmpty) {
          return const Center(child: Text('Votre panier est vide'));
        }
        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: panier.lignes.length,
                itemBuilder: (context, i) {
                  final ligne = panier.lignes[i];
                  final p = ligne.produit;
                  return Card(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 56,
                            height: 56,
                            child: Image.network(
                              p.image,
                              fit: BoxFit.contain,
                              errorBuilder: (c, e, s) =>
                                  const Icon(Icons.broken_image),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(p.title,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis),
                                const SizedBox(height: 4),
                                Text(
                                    '${p.price.toStringAsFixed(2)} \$ x ${ligne.quantite}'
                                    ' = ${ligne.total.toStringAsFixed(2)} \$'),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.remove_circle_outline),
                            onPressed: () => panier.retirer(p),
                          ),
                          Text('${ligne.quantite}'),
                          IconButton(
                            icon: const Icon(Icons.add_circle_outline),
                            onPressed: () => panier.ajouter(p),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete_outline),
                            onPressed: () => panier.supprimer(p),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Total (${panier.nombreArticles} articles)',
                            style: Theme.of(context).textTheme.titleMedium),
                        Text('${panier.total.toStringAsFixed(2)} \$',
                            style: Theme.of(context).textTheme.titleLarge),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: panier.vider,
                            child: const Text('Vider'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: FilledButton(
                            onPressed: () {
                              panier.vider();
                              Get.back();
                              Get.snackbar('Commande', 'Commande validée',
                                  snackPosition: SnackPosition.BOTTOM);
                            },
                            child: const Text('Commander'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
