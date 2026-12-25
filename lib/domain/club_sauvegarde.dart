class ClubSauvegarde {
  const ClubSauvegarde(this.nom, this.mois, this.total);
  final String nom;
  final int mois;
  final double total;

  double get moyenne => total / mois;
}
