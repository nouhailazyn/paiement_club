import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import '../../core/format.dart';

class Carte extends StatelessWidget {
  const Carte(this.titre, this.enfants, {super.key});
  final String titre;
  final List<Widget> enfants;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(titre,
                style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary)),
            const SizedBox(height: 12),
            ...enfants,
          ],
        ),
      ),
    );
  }
}

class ChampNombre extends StatelessWidget {
  const ChampNombre(this.label, this.onValue,
      {super.key, this.icone, this.suffixe = 'DH'});
  final String label, suffixe;
  final IconData? icone;
  final ValueChanged<double> onValue;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: TextFormField(
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
        ],
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: icone == null ? null : Icon(icone),
          suffixText: suffixe,
        ),
        onChanged: (v) => onValue(lireNombre(v)),
      ),
    );
  }
}

class Compteur extends StatelessWidget {
  const Compteur(this.label, this.valeur, this.max, this.onValue, {super.key});
  final String label;
  final int valeur, max;
  final ValueChanged<int> onValue;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(label)),
        IconButton.filledTonal(
          onPressed: valeur > 1 ? () => onValue(valeur - 1) : null,
          icon: const Icon(Icons.remove),
        ),
        SizedBox(
            width: 44, child: Text('$valeur', textAlign: TextAlign.center)),
        IconButton.filledTonal(
          onPressed: valeur < max ? () => onValue(valeur + 1) : null,
          icon: const Icon(Icons.add),
        ),
      ],
    );
  }
}

class Ligne extends StatelessWidget {
  const Ligne(this.label, this.valeur, {super.key});
  final String label, valeur;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Text(valeur, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
