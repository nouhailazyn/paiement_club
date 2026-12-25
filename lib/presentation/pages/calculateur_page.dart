import 'package:material_ui/material_ui.dart';
import '../../core/format.dart';
import '../../core/theme.dart';
import '../controllers/app_controller.dart';
import '../widgets/resultats.dart';
import '../widgets/saisie.dart';

class CalculateurPage extends StatelessWidget {
  const CalculateurPage(this.c, {super.key});
  final AppController c;

  @override
  Widget build(BuildContext context) {
    const blanc = TextStyle(color: Colors.white);
    // Se reconstruit à chaque changement du contrôleur
    return ListenableBuilder(
      listenable: c,
      builder: (context, _) => Scaffold(
        appBar: AppBar(
          title: Text(c.t('Mon abonnement')),
          backgroundColor: encre,
          foregroundColor: Colors.white,
          actions: [
            IconButton(
              onPressed: c.basculerTheme,
              icon: Icon(c.sombre ? Icons.light_mode : Icons.dark_mode),
            ),
            PopupMenuButton<String>(
              icon: const Icon(Icons.language),
              onSelected: c.changerLangue,
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'ar', child: Text('العربية')),
                PopupMenuItem(value: 'fr', child: Text('Français')),
                PopupMenuItem(value: 'en', child: Text('English')),
              ],
            ),
            IconButton(
              tooltip: c.t('Réinitialiser'),
              onPressed: c.reinitialiser,
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                key: ValueKey(c.version),
                padding: const EdgeInsets.all(12),
                child: Column(children: [Saisie(c), Resultats(c)]),
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
              color: encre,
              child: SafeArea(
                top: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${c.nomAffiche} · ${c.t('À payer aujourd’hui')}',
                        style: blanc),
                    Text(dh(c.abo.premierPaiement),
                        style: const TextStyle(
                            color: citron,
                            fontSize: 32,
                            fontWeight: FontWeight.bold)),
                    Text('${c.t('Puis')} ${dh(c.abo.mensuel)} ${c.t('par mois')}',
                        style: blanc),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
