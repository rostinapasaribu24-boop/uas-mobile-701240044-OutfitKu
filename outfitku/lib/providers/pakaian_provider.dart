import 'package:flutter/material.dart';
import '../models/pakaian.dart';
import '../services/database_helper.dart';

class PakaianProvider extends ChangeNotifier {
  List<Pakaian> _daftarPakaian = [];

  List<Pakaian> get daftarPakaian => _daftarPakaian;

  Future<void> ambilPakaian() async {
    final data =
        await DatabaseHelper.instance.ambilSemuaPakaian();

    _daftarPakaian = data.map((item) {
      return Pakaian.fromMap(item);
    }).toList();

    notifyListeners();
  }

  Future<void> tambah(Pakaian pakaian) async {
    await DatabaseHelper.instance.tambahPakaian(
      pakaian.toMap(),
    );
    await ambilPakaian();
  }

  Future<void> hapus(int id) async {
    await DatabaseHelper.instance.hapusPakaian(id);
    await ambilPakaian();
  }

  Future<void> ubah(Pakaian pakaian) async {
    if (pakaian.id == null) return;

    await DatabaseHelper.instance.ubahPakaian(
      pakaian.id!,
      pakaian.toMap(),
    );

    await ambilPakaian();
  }
}