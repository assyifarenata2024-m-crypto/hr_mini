import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mini/logic/gaji.dart';

void main() {
  group('hitungGajiBersih', () {
    test('potongan 8% dari gaji + tunjangan', () {
      final hasil = hitungGajiBersih(
        gajiPokok: 10000000,
        tunjangan: 1000000,
        potonganPersen: 8,
      );
      expect(hasil, equals(10120000)); // 11.000.000 - 880.000
    });

    test('tanpa potongan sama dengan bruto', () {
      expect(hitungGajiBersih(gajiPokok: 5000000, potonganPersen: 0), 5000000);
    });

    test('potongan negatif ditolak', () {
      expect(
        () => hitungGajiBersih(gajiPokok: 1, potonganPersen: -5),
        throwsArgumentError,
      );
    });

    test('gaji pokok negatif ditolak', () {
      expect(
        () => hitungGajiBersih(gajiPokok: -1, potonganPersen: 5),
        throwsA(isA<ArgumentError>()),
      );
    });
  });

  group('validasiEmail', () {
    test('email valid mengembalikan null', () {
      expect(validasiEmail('admin@company.com'), isNull);
    });

    test('email kosong ditolak', () {
      expect(validasiEmail('  '), 'Email tidak boleh kosong');
    });

    test('email tanpa domain ditolak', () {
      expect(validasiEmail('admin@'), 'Format email tidak valid');
    });
  });

  group('hitungProgress & formatRupiah', () {
    test('progres 3 dari 4 = 0.75', () {
      expect(hitungProgress(3, 4), closeTo(0.75, 0.0001));
    });

    test('total 0 tidak menyebabkan pembagian nol', () {
      expect(hitungProgress(5, 0), 0);
    });

    test('format ribuan dengan titik', () {
      expect(formatRupiah(10120000), 'Rp 10.120.000');
    });
  });
}