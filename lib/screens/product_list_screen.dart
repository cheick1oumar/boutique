import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/favoris_controller.dart';
import '../controllers/panier_controller.dart';
import '../controllers/product_controller.dart';
import '../widgets/carte_produit.dart';
import '../widgets/ecran_erreur.dart';
import 'panier_screen.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final produits = Get.find<ProductController>();
    final favoris = Get.find<FavorisController>();
    final panier = Get.find<PanierController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Boutique'),
        actions: [
          // Cœur : filtre « favoris seulement » + compteur
          Obx(() => IconButton(
                tooltip: 'Favoris',
                onPressed: () => produits.favorisSeulement.toggle(),
                icon: Badge(
                  label: Text('${favoris.nombre}'),
                  isLabelVisible: favoris.nombre > 0,
                  child: Icon(
                    produits.favorisSeulement.value
                        ? Icons.favorite
                        : Icons.favorite_border,
                  ),
                ),
              )),
          // Panier + compteur
          Obx(() => IconButton(
                tooltip: 'Panier',
                onPressed: () => Get.to(() => const PanierScreen()),
                icon: Badge(
                  label: Text('${panier.nombreArticles}'),
                  isLabelVisible: panier.nombreArticles > 0,
                  child: const Icon(Icons.shopping_cart_outlined),
                ),
              )),
        ],
      ),
      body: Obx(() {
        final erreur = produits.erreur.value;

        // 1) chargement
        if (produits.chargement.value && produits.produits.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        // 2) erreur
        if (erreur != null && produits.produits.isEmpty) {
          return EcranErreur(message: erreur, onRetry: produits.charger);
        }
        // 3) données
        final liste = produits.favorisSeulement.value
            ? produits.produits.where((p) => favoris.estFavori(p.id)).toList()
            : produits.produits.toList();

        if (liste.isEmpty) {
          return const Center(child: Text('Aucun favori pour le moment'));
        }
        return RefreshIndicator(
          onRefresh: produits.charger,
          child: ListView.builder(
            itemCount: liste.length,
            itemBuilder: (context, i) => CarteProduit(
              key: ValueKey(liste[i].id),
              produit: liste[i],
            ),
          ),
        );
      }),
    );
  }
}
