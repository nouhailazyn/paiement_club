/// Toutes les règles de calcul, sans aucune dépendance à Flutter.
class Abonnement {
  bool parSeance = false;
  int seances = 3, mois = 1;
  double prix = 0, inscription = 0;
  double remise = 0, remise3 = 0, remise12 = 0;
  final Map<int, double> extras = {};

  // 4 semaines par mois
  double get base => parSeance ? prix * seances * 4 : prix;
  double get services => extras.values.fold(0.0, (s, p) => s + p);

  double remiseDe(int m) {
    var r = remise;
    if (m >= 3 && remise3 > r) r = remise3;
    if (m >= 12 && remise12 > r) r = remise12;
    return r;
  }

  double mensuelDe(int m) => ((base + services) * (1 - remiseDe(m) / 100) * 100).round() / 100;
  double totalDe(int m) => mensuelDe(m) * m + inscription;

  double get mensuel => mensuelDe(mois);
  double get reduction => base + services - mensuel;
  double get premierPaiement => mensuel + inscription;
  double get total => totalDe(mois);
}
