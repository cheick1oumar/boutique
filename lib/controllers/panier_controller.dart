import 'dart:convert';

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/ligne_panier.dart';
import '../models/product.dart';

class PanierController extends GetxController {
  final lignes = <LignePanier>[].obs;

  static const _cle = 'panier';

  int get nombreArticles => lignes.fold<int>(0, (n, l) => n + l.quantite);

  double get total => lignes.fold<double>(0, (s, l) => s + l.total);

  @override
  void onInit() {
    super.onInit();
    _charger();
    // À chaque changement du panier, on le sauvegarde.
    ever(lignes, (_) => _sauver());
  }

  void ajouter(Product p) {
    final i = lignes.indexWhere((l) => l.produit.id == p.id);
    if (i < 0) {
      lignes.add(LignePanier(p, 1));
    } else {
      lignes[i] = lignes[i].avec(lignes[i].quantite + 1);
    }
  }

  /// Retire une unité ; à zéro, la ligne disparaît.
  void retirer(Product p) {
    final i = lignes.indexWhere((l) => l.produit.id == p.id);
    if (i < 0) return;
    final q = lignes[i].quantite - 1;
    if (q == 0) {
      lignes.removeAt(i);
    } else {
      lignes[i] = lignes[i].avec(q);
    }
  }

  /// Supprime toute la ligne, quelle que soit la quantité.
  void supprimer(Product p) =>
      lignes.removeWhere((l) => l.produit.id == p.id);

  void vider() => lignes.clear();

  Future<void> _charger() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final texte = prefs.getString(_cle);
      if (texte == null) return;
      final List<dynamic> data = jsonDecode(texte);
      lignes.assignAll(
        data.map((j) => LignePanier.fromJson(j as Map<String, dynamic>)),
      );
    } catch (_) {
      // Données illisibles : on repart d'un panier vide.
    }
  }

  Future<void> _sauver() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _cle,
        jsonEncode(lignes.map((l) => l.toJson()).toList()),
      );
    } catch (_) {
      // La sauvegarde est un confort : on ignore l'échec.
    }
  }
}
