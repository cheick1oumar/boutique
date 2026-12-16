import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Les identifiants des produits mis en favoris.
class FavorisController extends GetxController {
  final ids = <int>{}.obs;

  static const _cle = 'favoris';

  int get nombre => ids.length;

  bool estFavori(int id) => ids.contains(id);

  @override
  void onInit() {
    super.onInit();
    _charger();
    ever(ids, (_) => _sauver());
  }

  void basculer(int id) {
    if (!ids.remove(id)) ids.add(id);
  }

  Future<void> _charger() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final liste = prefs.getStringList(_cle);
      if (liste == null) return;
      ids.clear();
      ids.addAll(liste.map(int.parse));
    } catch (_) {
      // Données illisibles : on repart sans favoris.
    }
  }

  Future<void> _sauver() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_cle, ids.map((i) => i.toString()).toList());
    } catch (_) {
      // La sauvegarde est un confort : on ignore l'échec.
    }
  }
}
