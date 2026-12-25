import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/format.dart';
import '../../core/theme.dart';
import '../controllers/app_controller.dart';
import 'communs.dart';

/// Comparaison, détail, partage et clubs enregistrés.
class Resultats extends StatelessWidget {
  const Resultats(this.c, {super.key});
  final AppController c;

  Future<void> _partager(BuildContext context) async {
    final a = c.abo;
    final message = [
      '${c.nomAffiche} (${c.t(c.activite)})',
      '${c.t('Mensualité')} : ${dh(a.mensuel)}',
      '${c.t('Inscription')} : ${dh(a.inscription)}',
      '${c.t('À payer aujourd’hui')} : ${dh(a.premierPaiement)}',
      '${c.t('Total')} (${a.mois} ${c.t('mois')}) : ${dh(a.total)}',
    ].join('\n');
    final ok = await launchUrl(
        Uri.parse('https://wa.me/?text=${Uri.encodeComponent(message)}'),
        mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(c.t('Impossible d’ouvrir WhatsApp'))));
    }
  }

  Widget _duree(BuildContext context, int m) {
    final choisi = c.abo.mois == m;
    final couleurs = Theme.of(context).colorScheme;
    final style = TextStyle(color: choisi ? encre : couleurs.onSurface);
    return Expanded(
      child: InkWell(
        onTap: () => c.modifier(() => c.abo.mois = m),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 3),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: choisi ? citron : couleurs.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Text('$m ${c.t('mois')}', style: style),
              FittedBox(
                child: Text(dh(c.abo.totalDe(m)),
                    style: style.copyWith(fontWeight: FontWeight.bold)),
              ),
              FittedBox(
                child: Text('${dh(c.abo.totalDe(m) / m)} / ${c.t('mois')}',
                    style: style),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final a = c.abo;
    final min = c.clubs.isEmpty
        ? 0.0
        : c.clubs.map((e) => e.moyenne).reduce((x, y) => x < y ? x : y);

    return Column(
      children: [
        Carte(c.t('Comparer les durées'), [
          Row(children: [for (final m in [1, 3, 12]) _duree(context, m)]),
        ]),
        Carte(c.t('Détail du calcul'), [
          Ligne(c.t('Abonnement par mois'), dh(a.base)),
          Ligne(c.t('Services par mois'), dh(a.services)),
          Ligne('${c.t('Remise')} (${a.remiseDe(a.mois).toStringAsFixed(0)} %)',
              '- ${dh(a.reduction)}'),
          Ligne(c.t('Mensualité'), dh(a.mensuel)),
          Ligne(c.t('Inscription'), dh(a.inscription)),
          const Divider(),
          Ligne('${c.t('Total')} (${a.mois} ${c.t('mois')})', dh(a.total)),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () => _partager(context),
            icon: const Icon(Icons.share),
            label: Text(c.t('Partager sur WhatsApp')),
          ),
          OutlinedButton.icon(
            onPressed: a.total > 0 ? c.sauvegarder : null,
            icon: const Icon(Icons.bookmark_add_outlined),
            label: Text(c.t('Enregistrer ce calcul')),
          ),
        ]),
        Carte(c.t('Mes clubs (3 maximum)'), [
          if (c.clubs.isEmpty) Text(c.t('Aucun calcul enregistré.')),
          for (final club in c.clubs)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(club.moyenne == min
                  ? Icons.emoji_events
                  : Icons.storefront),
              title: Text(c.t(club.nom)),
              subtitle: Text('${dh(club.moyenne)} / ${c.t('mois')} · '
                  '${club.mois} ${c.t('mois')} : ${dh(club.total)}'),
              trailing: IconButton(
                tooltip: c.t('Supprimer'),
                onPressed: () => c.supprimer(club),
                icon: const Icon(Icons.delete_outline),
              ),
            ),
        ]),
      ],
    );
  }
}
