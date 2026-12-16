import 'package:get/get.dart';

/// Les identifiants des produits mis en favoris.
class FavorisController extends GetxController {
  final ids = <int>{}.obs;

  int get nombre => ids.length;

  bool estFavori(int id) => ids.contains(id);

  void basculer(int id) {
    if (!ids.remove(id)) ids.add(id);
  }
}
