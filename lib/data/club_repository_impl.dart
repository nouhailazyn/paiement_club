import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../domain/club_repository.dart';
import '../domain/club_sauvegarde.dart';

class ClubRepositoryImpl implements ClubRepository {
  final _prefs = SharedPreferencesAsync();

  @override
  Future<List<ClubSauvegarde>> lireClubs() async {
    final liste = await _prefs.getStringList('calculs') ?? [];
    return liste.map((t) {
      final j = jsonDecode(t) as Map<String, dynamic>;
      return ClubSauvegarde(j['nom'] as String, (j['mois'] as num).toInt(),
          (j['total'] as num).toDouble());
    }).toList();
  }

  @override
  Future<void> ecrireClubs(List<ClubSauvegarde> clubs) =>
      _prefs.setStringList('calculs', [
        for (final c in clubs)
          jsonEncode({'nom': c.nom, 'mois': c.mois, 'total': c.total}),
      ]);

  @override
  Future<String?> lire(String cle) => _prefs.getString(cle);

  @override
  Future<void> ecrire(String cle, String valeur) =>
      _prefs.setString(cle, valeur);
}
