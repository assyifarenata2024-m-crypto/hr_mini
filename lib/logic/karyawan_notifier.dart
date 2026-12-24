import 'package:flutter/foundation.dart';
import '../models/karyawan.dart';

class KaryawanNotifier extends ChangeNotifier {
  final List<Karyawan> _daftar = [];
  String _query = '';
  String? _divisi;

  List<Karyawan> get semua => List.unmodifiable(_daftar);

  List<Karyawan> get daftarTerfilter {
    final q = _query.toLowerCase();
    return _daftar.where((k) {
      final cocokNama = k.nama.toLowerCase().contains(q);
      final cocokDivisi = _divisi == null || k.divisi == _divisi;
      return cocokNama && cocokDivisi;
    }).toList();
  }

  int get totalGaji => _daftar.fold(0, (sum, k) => sum + k.gajiPokok);

  void tambahKaryawan(Karyawan k) {
    if (_daftar.any((e) => e.nik == k.nik)) {
      throw StateError('NIK ${k.nik} sudah terdaftar');
    }
    _daftar.add(k);
    notifyListeners();
  }

  void setSearch(String q) {
    _query = q.trim();
    notifyListeners();
  }

  void setDivisi(String? divisi) {
    _divisi = divisi;
    notifyListeners();
  }

  /// Data contoh untuk latihan performa (60 karyawan dengan foto).
  void isiDataContoh({int jumlah = 60}) {
    const depan = [
      'Budi', 'Citra', 'Dewi', 'Eko', 'Fajar',
      'Gita', 'Hadi', 'Indah', 'Joko', 'Kartika',
    ];
    const divisi = ['Engineering', 'Sales', 'HRD', 'Finance'];
    for (var i = 1; i <= jumlah; i++) {
      _daftar.add(Karyawan(
        nik: 'E${i.toString().padLeft(3, '0')}',
        nama: '${depan[i % depan.length]} $i',
        divisi: divisi[i % divisi.length],
        gajiPokok: 5000000 + i * 100000,
        fotoUrl: 'https://i.pravatar.cc/150?img=${i % 70 + 1}',
      ));
    }
    notifyListeners();
  }
}