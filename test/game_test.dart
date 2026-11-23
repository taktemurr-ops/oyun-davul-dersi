import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_davul_dersi/oyun_davul_dersi.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(davulDersiConfig.title.length, 33);
    expect(davulDersiConfig.tagline.length, 33);
    for (final s in davulDersiConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(davulDersiConfig.gameId, davulDersiId);
    expect(davulDersiRules.gameId, davulDersiId);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(davulDersiRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: davulDersiId, optionalMechanics: davulDersiRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(davulDersiRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
