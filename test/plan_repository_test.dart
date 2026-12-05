import 'package:flutter_test/flutter_test.dart';
import 'package:planlama/data/repositories/plan_repository.dart';

void main() {
  test('başlangıç programı ve etkinlikleri oluşturur', () {
    final plans = PlanRepository().seed();
    expect(plans, isNotEmpty);
    expect(plans.first.entries, isNotEmpty);
  });
}
