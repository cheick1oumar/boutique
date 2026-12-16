import 'package:get/get.dart';

import '../models/product.dart';
import '../services/product_api.dart';

/// État de la liste : chargement, erreur, données.
class ProductController extends GetxController {
  ProductController({ProductApi? api}) : _api = api ?? ProductApi();

  final ProductApi _api;

  final produits = <Product>[].obs;
  final chargement = false.obs;
  final erreur = RxnString();
  final favorisSeulement = false.obs;

  @override
  void onInit() {
    super.onInit();
    charger();
  }

  Future<void> charger() async {
    chargement.value = true;
    erreur.value = null;
    try {
      produits.value = await _api.fetchAll();
    } catch (e) {
      erreur.value = 'Impossible de charger les produits';
    } finally {
      chargement.value = false;
    }
  }
}
