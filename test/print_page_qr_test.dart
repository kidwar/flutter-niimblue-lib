import 'package:flutter_test/flutter_test.dart';
import 'package:niim_blue_flutter/niim_blue_flutter.dart';

/// Returns true if a 7x7 QR finder pattern starts at ([x], [y]) on [page].
bool _hasFinderPattern(PrintPage page, int x, int y) {
  for (var r = 0; r < 7; r++) {
    for (var c = 0; c < 7; c++) {
      final onOuterRing = r == 0 || r == 6 || c == 0 || c == 6;
      final inCenter = r >= 2 && r <= 4 && c >= 2 && c <= 4;
      final expected = (onOuterRing || inCenter) ? 1 : 0;
      if (page.pixels[y + r][x + c] != expected) return false;
    }
  }
  return true;
}

void main() {
  group('PrintPage.addQR', () {
    test('renders a QR code at native module size for every ECC level', () {
      for (final ecl in QRErrorCorrection.values) {
        final page = PrintPage(100, 100);
        page.addQR('hello', QROptions(x: 0, y: 0, ecl: ecl));

        // "hello" fits in a version 1 QR code (21x21 modules) at every level.
        const size = 21;
        expect(_hasFinderPattern(page, 0, 0), isTrue, reason: '$ecl top-left');
        expect(_hasFinderPattern(page, size - 7, 0), isTrue,
            reason: '$ecl top-right');
        expect(_hasFinderPattern(page, 0, size - 7), isTrue,
            reason: '$ecl bottom-left');

        // Nothing is drawn outside the QR code area.
        for (var y = 0; y < page.height; y++) {
          for (var x = 0; x < page.width; x++) {
            if (x >= size || y >= size) {
              expect(page.pixels[y][x], 0, reason: '$ecl pixel ($x,$y)');
            }
          }
        }
      }
    });

    test('higher error correction produces a larger QR code', () {
      int drawnWidth(QRErrorCorrection ecl) {
        final page = PrintPage(200, 200);
        page.addQR('https://github.com/kidwar/flutter-niimblue-lib',
            QROptions(x: 0, y: 0, ecl: ecl));
        // First row of a QR code is dark at both ends (finder patterns).
        return page.pixels[0].lastIndexOf(1) + 1;
      }

      expect(drawnWidth(QRErrorCorrection.high),
          greaterThan(drawnWidth(QRErrorCorrection.low)));
    });

    test('scales the QR code to the requested width', () {
      final page = PrintPage(200, 200);
      page.addQR('hello', const QROptions(x: 10, y: 10, width: 84));

      // 21 modules scaled to 84px => 4px per module.
      expect(page.pixels[10][10], 1);
      expect(page.pixels[10][10 + 83], 1);
      expect(page.pixels[10][10 + 84], 0);
      expect(page.pixels[10 + 83][10], 1);
      expect(page.pixels[10 + 84][10], 0);
    });
  });
}
