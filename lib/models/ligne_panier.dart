import 'product.dart';

/// Une ligne du panier : un produit et sa quantité (objet immuable).
class LignePanier {
  const LignePanier(this.produit, this.quantite);

  final Product produit;
  final int quantite;

  /// Renvoie une copie avec une autre quantité.
  LignePanier avec(int q) => LignePanier(produit, q);

  double get total => produit.price * quantite;

  Map<String, dynamic> toJson() => {
        'produit': produit.toJson(),
        'quantite': quantite,
      };

  factory LignePanier.fromJson(Map<String, dynamic> j) => LignePanier(
        Product.fromJson(j['produit'] as Map<String, dynamic>),
        j['quantite'] as int,
      );
}
