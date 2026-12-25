double lireNombre(String v) => double.tryParse(v.replaceAll(',', '.')) ?? 0;
String dh(double v) => '${v.toStringAsFixed(2)} DH';
