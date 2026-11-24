import 'package:flutter/material.dart';

enum TagihanStatus { menunggu, lunas }
enum TagihanTipe { wajib, iuranKhusus }

class TagihanModel {
  final String id;
  final String nama;
  final String deskripsi;
  final int jumlah;
  final TagihanStatus status;
  final TagihanTipe tipe;
  final IconData icon;

  const TagihanModel({
    required this.id,
    required this.nama,
    required this.deskripsi,
    required this.jumlah,
    required this.status,
    required this.tipe,
    required this.icon,
  });

  String get formatRupiah {
    final s = jumlah.toString();
    final buf = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
      buf.write(s[i]);
    }
    return 'Rp ${buf.toString()}';
  }
}
