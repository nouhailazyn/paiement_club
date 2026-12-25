import 'package:flutter/foundation.dart';
import '../../core/traductions.dart';
import '../../domain/abonnement.dart';
import '../../domain/club_repository.dart';
import '../../domain/club_sauvegarde.dart';

class AppController extends ChangeNotifier {
  AppController(this._repo);
  final ClubRepository _repo;

  String langue = 'fr';
  bool sombre = false;
  String club = '';
  String activite = 'Gym';
  Abonnement abo = Abonnement();
  List<ClubSauvegarde> clubs = [];
  int version = 0; // change pour vider les champs
  int _idExtra = 0;

  String t(String cle) => traduire(langue, cle);
  String get nomAffiche => club.trim().isEmpty ? t(activite) : club.trim();

  Future<void> charger() async {
    langue = await _repo.lire('langue') ?? 'fr';
    sombre = await _repo.lire('theme') == 'sombre';
    clubs = await _repo.lireClubs();
    notifyListeners();
  }

  void modifier(VoidCallback action) {
    action();
    notifyListeners();
  }

  void ajouterExtra() => modifier(() => abo.extras[_idExtra++] = 0);

  void changerLangue(String l) {
    modifier(() => langue = l);
    _repo.ecrire('langue', l);
  }

  void basculerTheme() {
    modifier(() => sombre = !sombre);
    _repo.ecrire('theme', sombre ? 'sombre' : 'clair');
  }

  void reinitialiser() => modifier(() {
        abo = Abonnement();
        club = '';
        activite = 'Gym';
        version++;
      });

  Future<void> sauvegarder() async {
    final nom = club.trim().isEmpty ? activite : club.trim();
    modifier(() {
      clubs.removeWhere((c) => c.nom == nom);
      if (clubs.length == 3) clubs.removeAt(0);
      clubs.add(ClubSauvegarde(nom, abo.mois, abo.total));
    });
    await _repo.ecrireClubs(clubs);
  }

  Future<void> supprimer(ClubSauvegarde c) async {
    modifier(() => clubs.remove(c));
    await _repo.ecrireClubs(clubs);
  }
}
