import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mini/logic/karyawan_notifier.dart';
import 'package:hr_mini/models/karyawan.dart';

void main() {
  late KaryawanNotifier notifier;

  setUp(() {
    notifier = KaryawanNotifier()
      ..tambahKaryawan(const Karyawan(
          nik: 'E1', nama: 'Budi', divisi: 'Eng', gajiPokok: 9000000))
      ..tambahKaryawan(const Karyawan(
          nik: 'S1', nama: 'Citra', divisi: 'Sales', gajiPokok: 7000000));
  });

  test('setSearch memfilter nama tanpa peduli huruf besar', () {
    notifier.setSearch('budi');
    expect(notifier.daftarTerfilter.map((k) => k.nama), ['Budi']);
    notifier.setSearch('');
    expect(notifier.daftarTerfilter, hasLength(2));
  });

  test('setDivisi + setSearch bekerja bersamaan', () {
    notifier.setDivisi('Sales');
    notifier.setSearch('budi');
    expect(notifier.daftarTerfilter, isEmpty);
  });

  test('NIK ganda ditolak dan daftar tidak berubah', () {
    expect(
      () => notifier.tambahKaryawan(const Karyawan(
          nik: 'E1', nama: 'Lain', divisi: 'Eng', gajiPokok: 1)),
      throwsStateError,
    );
    expect(notifier.semua, hasLength(2));
  });

  test('tambahKaryawan memberi tahu listener tepat sekali', () {
    var dipanggil = 0;
    notifier.addListener(() => dipanggil++);
    notifier.tambahKaryawan(const Karyawan(
        nik: 'H1', nama: 'Dewi', divisi: 'HRD', gajiPokok: 6000000));
    expect(dipanggil, 1);
    expect(notifier.totalGaji, 22000000);
  });
}