import 'package:get/get.dart';

import '../models/ligne_panier.dart';
import '../models/product.dart';

class PanierController extends GetxController {
  final lignes = <LignePanier>[].obs;

  int get nombreArticles => lignes.fold(0, (s, l) => s + l.quantite);

  double get total => lignes.fold(0.0, (s, l) => s + l.total);

  void ajouter(Product p) {
    final i = lignes.indexWhere((l) => l.produit.id == p.id);
    if (i == -1) {
      lignes.add(LignePanier(produit: p));
    } else {
      lignes[i].quantite++;
      lignes.refresh();
    }
  }

  void diminuer(Product p) {
    final i = lignes.indexWhere((l) => l.produit.id == p.id);
    if (i == -1) return;
    if (lignes[i].quantite > 1) {
      lignes[i].quantite--;
      lignes.refresh();
    } else {
      lignes.removeAt(i);
    }
  }

  void retirer(Product p) => lignes.removeWhere((l) => l.produit.id == p.id);

  void vider() => lignes.clear();
}
