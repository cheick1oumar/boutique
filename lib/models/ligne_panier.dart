import 'product.dart';

/// Une ligne du panier : un produit et la quantité choisie.
class LignePanier {
  final Product produit;
  int quantite;

  LignePanier({required this.produit, this.quantite = 1});

  double get total => produit.price * quantite;
}
