import 'dart:async';
import 'package:flutter/material.dart';

class HalamanJam extends StatefulWidget {
  const HalamanJam({super.key});

  @override
  State<HalamanJam> createState() => _HalamanJamState();
}

class _HalamanJamState extends State<HalamanJam> {
  String _waktu = DateTime.now().toString();
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() {
        _waktu = DateTime.now().toString();
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Halaman Jam')),
      body: Center(
        child: Text(
          _waktu,
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}