import 'package:aqsha/core/licenses/asset_licenses.dart';
import 'package:aqsha/core/ui/celebration_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('каждая объёмная картинка лежит в приложении и это PNG', () async {
    for (final CelebrationImage image in CelebrationImage.values) {
      final ByteData data = await rootBundle.load(image.asset);
      final Uint8List bytes = data.buffer.asUint8List();
      expect(bytes.sublist(1, 4), 'PNG'.codeUnits, reason: image.asset);
    }
  });

  test('лицензии Inter и Fluent Emoji — в «Благодарностях», один раз', () async {
    registerAssetLicenses();
    registerAssetLicenses();
    final List<LicenseEntry> all = await LicenseRegistry.licenses.toList();
    String textOf(String package) => all
        .where((LicenseEntry e) => e.packages.contains(package))
        .expand((LicenseEntry e) => e.paragraphs)
        .map((LicenseParagraph p) => p.text)
        .join('\n');

    expect(
      all.where((LicenseEntry e) => e.packages.contains('Inter')),
      hasLength(1),
    );
    expect(textOf('Inter'), contains('SIL Open Font License'));
    expect(textOf('Fluent Emoji'), contains('MIT License'));
  });
}
