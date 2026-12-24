import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../logic/gaji.dart';
import '../logic/karyawan_notifier.dart';

// SENGAJA LAMBAT hanya untuk perbandingan di DevTools
class HalamanKaryawanLambat extends StatefulWidget {
  const HalamanKaryawanLambat({super.key});

  @override
  State<HalamanKaryawanLambat> createState() => _LambatState();
}

class _LambatState extends State<HalamanKaryawanLambat> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final daftar = context
        .watch<KaryawanNotifier>()
        .semua
        .where((k) => k.nama.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text('Karyawan (lambat)')),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(12),
            child: TextField(
              onChanged: (q) => setState(() => _query = q), // rebuild semua
              decoration: InputDecoration(hintText: 'Cari nama karyawan'),
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                for (final k in daftar)
                  ListTile(
                    leading: ClipOval(
                      child: Image.network(
                        k.fotoUrl, // tanpa cache disk
                        width: 48,
                        height: 48,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(k.nama),
                    subtitle: Text('${k.nik} ${k.divisi}'),
                    trailing: Text(formatRupiah(k.gajiPokok)),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}