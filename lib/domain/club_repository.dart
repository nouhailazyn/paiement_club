import 'club_sauvegarde.dart';

abstract class ClubRepository {
  Future<List<ClubSauvegarde>> lireClubs();
  Future<void> ecrireClubs(List<ClubSauvegarde> clubs);
  Future<String?> lire(String cle);
  Future<void> ecrire(String cle, String valeur);
}
