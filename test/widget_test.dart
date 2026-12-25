import 'package:flutter_test/flutter_test.dart';
import 'package:paiement_club/domain/abonnement.dart';

void main() {
  test('remise selon la durée', () {
    final a = Abonnement()
      ..prix = 200
      ..inscription = 100
      ..remise3 = 10
      ..remise12 = 20;
    expect(a.totalDe(1), 300);
    expect(a.totalDe(3), 640);
    expect(a.totalDe(12), 2020);
  });
}
