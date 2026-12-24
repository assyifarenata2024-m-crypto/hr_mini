/// Gaji bersih = (gaji pokok + tunjangan) - potongan persen.
int hitungGajiBersih({
  required int gajiPokok,
  int tunjangan = 0,
  required double potonganPersen,
}) {
  if (gajiPokok < 0 || tunjangan < 0) {
    throw ArgumentError('Gaji dan tunjangan tidak boleh negatif');
  }
  if (potonganPersen < 0 || potonganPersen > 100) {
    throw ArgumentError('Potongan harus di antara 0 dan 100 persen');
  }
  final bruto = gajiPokok + tunjangan;
  return (bruto - bruto * potonganPersen / 100).round();
}

/// Validator untuk TextFormField email. null = valid.
String? validasiEmail(String? value) {
  final v = value?.trim() ?? '';
  if (v.isEmpty) return 'Email tidak boleh kosong';
  final ok = RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$').hasMatch(v);
  return ok ? null : 'Format email tidak valid';
}

/// Progres 0.0 - 1.0, aman untuk total == 0.
double hitungProgress(int selesai, int total) {
  if (total <= 0) return 0;
  return (selesai / total).clamp(0, 1).toDouble();
}

/// 10120000 -> 'Rp 10.120.000'
String formatRupiah(int nilai) {
  final s = nilai.abs().toString();
  final buf = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
    buf.write(s[i]);
  }
  return '${nilai < 0 ? '-' : ''}Rp $buf';
}