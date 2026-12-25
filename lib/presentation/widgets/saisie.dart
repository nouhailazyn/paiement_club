import 'package:material_ui/material_ui.dart';
import '../controllers/app_controller.dart';
import 'communs.dart';

const activites = <String, IconData>{
  'Gym': Icons.fitness_center,
  'Natation': Icons.pool,
  'Football': Icons.sports_soccer,
  'Arts martiaux': Icons.sports_martial_arts,
  'Autre': Icons.groups,
};

/// Les cartes que l’utilisateur remplit.
class Saisie extends StatelessWidget {
  const Saisie(this.c, {super.key});
  final AppController c;

  @override
  Widget build(BuildContext context) {
    final a = c.abo;
    double pourcent(double v) => v.clamp(0, 100).toDouble();

    return Column(
      children: [
        Carte(c.t('Votre club'), [
          TextFormField(
            decoration: InputDecoration(
                labelText: c.t('Nom du club'),
                prefixIcon: const Icon(Icons.storefront)),
            onChanged: (v) => c.modifier(() => c.club = v),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final e in activites.entries)
                ChoiceChip(
                  avatar: Icon(e.value, size: 18),
                  label: Text(c.t(e.key)),
                  showCheckmark: false,
                  selected: c.activite == e.key,
                  onSelected: (_) => c.modifier(() => c.activite = e.key),
                ),
            ],
          ),
        ]),
        Carte(c.t('Tarif'), [
          SegmentedButton<bool>(
            segments: [
              ButtonSegment(value: false, label: Text(c.t('Par mois'))),
              ButtonSegment(value: true, label: Text(c.t('Par séance'))),
            ],
            selected: {a.parSeance},
            onSelectionChanged: (s) => c.modifier(() => a.parSeance = s.first),
          ),
          ChampNombre(
              c.t(a.parSeance ? 'Prix d’une séance' : 'Prix par mois'),
              icone: Icons.payments_outlined,
              (v) => c.modifier(() => a.prix = v)),
          if (a.parSeance)
            Compteur(c.t('Séances par semaine'), a.seances, 14,
                (v) => c.modifier(() => a.seances = v)),
          ChampNombre(
              c.t('Frais d’inscription'),
              icone: Icons.how_to_reg,
              (v) => c.modifier(() => a.inscription = v)),
        ]),
        Carte(c.t('Services en plus'), [
          for (final id in a.extras.keys)
            Row(
              key: ValueKey(id),
              children: [
                Expanded(
                  flex: 3,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: TextFormField(
                      decoration:
                          InputDecoration(labelText: c.t('Service')),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 2,
                  child: ChampNombre(c.t('Prix/mois'),
                      (v) => c.modifier(() => a.extras[id] = v)),
                ),
                IconButton(
                  tooltip: c.t('Supprimer'),
                  onPressed: () => c.modifier(() => a.extras.remove(id)),
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),
          TextButton.icon(
            onPressed: c.ajouterExtra,
            icon: const Icon(Icons.add),
            label: Text(c.t('Ajouter un service')),
          ),
        ]),
        Carte(c.t('Durée et remise'), [
          Compteur(c.t('Nombre de mois'), a.mois, 24,
              (v) => c.modifier(() => a.mois = v)),
          ChampNombre(
              c.t('Remise générale'),
              icone: Icons.local_offer_outlined,
              suffixe: '%',
              (v) => c.modifier(() => a.remise = pourcent(v))),
          ChampNombre(
              c.t('Remise dès 3 mois'),
              icone: Icons.event_repeat,
              suffixe: '%',
              (v) => c.modifier(() => a.remise3 = pourcent(v))),
          ChampNombre(
              c.t('Remise dès 12 mois'),
              icone: Icons.workspace_premium,
              suffixe: '%',
              (v) => c.modifier(() => a.remise12 = pourcent(v))),
        ]),
      ],
    );
  }
}
