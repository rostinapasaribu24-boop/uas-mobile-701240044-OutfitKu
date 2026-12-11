import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/pakaian.dart';
import '../providers/pakaian_provider.dart';

class OutfitPlannerScreen extends StatefulWidget {
  const OutfitPlannerScreen({super.key});

  @override
  State<OutfitPlannerScreen> createState() =>
      _OutfitPlannerScreenState();
}

class _OutfitPlannerScreenState
    extends State<OutfitPlannerScreen> {
  int? atasanId;
  int? bawahanId;
  int? alasKakiId;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      context.read<PakaianProvider>().ambilPakaian();
    });
  }

  // MENCARI DATA PAKAIAN

  Pakaian? cariPakaian(List<Pakaian> daftar, int? id) {
    if (id == null) return null;

    for (final pakaian in daftar) {
      if (pakaian.id == id) {
        return pakaian;
      }
    }

    return null;
  }

  // DROPDOWN PILIHAN PAKAIAN

  Widget dropdownPakaian({
    required String judul,
    required int? nilai,
    required List<Pakaian> daftar,
    required ValueChanged<int?> onChanged,
  }) {
    final nilaiValid = daftar.any(
      (pakaian) => pakaian.id == nilai,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          judul,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),

        DropdownButtonFormField<int>(
          initialValue: nilaiValid ? nilai : null,
          isExpanded: true,
          decoration: InputDecoration(
            hintText: 'Pilih $judul',
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 15,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          items: daftar.map((pakaian) {
            return DropdownMenuItem<int>(
              value: pakaian.id,
              child: Text(pakaian.nama),
            );
          }).toList(),
          onChanged: onChanged,
        ),

        const SizedBox(height: 20),
      ],
    );
  }

  // TAMPILAN FOTO PAKAIAN

  Widget fotoPakaian(Pakaian? pakaian) {
    if (pakaian == null ||
        pakaian.foto == null ||
        pakaian.foto!.isEmpty) {
      return Container(
        height: 110,
        width: 100,
        decoration: BoxDecoration(
          color: Colors.pink.shade50,
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Icon(
          Icons.checkroom,
          size: 40,
          color: Colors.pink,
        ),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image.file(
        File(pakaian.foto!),
        height: 110,
        width: 100,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: 110,
            width: 100,
            color: Colors.pink.shade50,
            child: const Icon(
              Icons.broken_image,
              color: Colors.pink,
              size: 40,
            ),
          );
        },
      ),
    );
  }

  // ITEM PREVIEW

  Widget itemPreview(String judul, Pakaian? pakaian) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        children: [
          fotoPakaian(pakaian),
          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  judul,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  pakaian?.nama ?? 'Belum dipilih',
                  style: const TextStyle(fontSize: 14),
                ),
                if (pakaian != null)
                  Text(
                    '${pakaian.kategori} - ${pakaian.warna}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade700,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // MEMBUAT OUTFIT

  void buatOutfit() {
    final atasan = context.read<PakaianProvider>()
        .daftarPakaian
        .where((p) => p.id == atasanId)
        .firstOrNull;

    final bawahan = context.read<PakaianProvider>()
        .daftarPakaian
        .where((p) => p.id == bawahanId)
        .firstOrNull;

    final alasKaki = context.read<PakaianProvider>()
        .daftarPakaian
        .where((p) => p.id == alasKakiId)
        .firstOrNull;

    if (atasan == null ||
        bawahan == null ||
        alasKaki == null) {
      return;
    }

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Outfit Berhasil Dibuat!'),
          content: const Text(
            'Kombinasi pakaian kamu sudah berhasil dipilih.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  // TAMPILAN UTAMA

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade50,

      appBar: AppBar(
        title: const Text(
          'Outfit Planner',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.pink.shade100,
      ),

      body: Consumer<PakaianProvider>(
        builder: (context, provider, child) {
          final daftar = provider.daftarPakaian;

          if (daftar.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.checkroom,
                    size: 75,
                    color: Colors.pink,
                  ),
                  SizedBox(height: 15),
                  Text(
                    'Belum ada pakaian.',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Tambahkan pakaian terlebih dahulu.',
                  ),
                ],
              ),
            );
          }

          final atasan = cariPakaian(daftar, atasanId);
          final bawahan = cariPakaian(daftar, bawahanId);
          final alasKaki = cariPakaian(daftar, alasKakiId);

          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const Text(
                'Buat Kombinasi Outfit Kamu!',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Pilih atasan, bawahan, dan alas kaki '
                'dari koleksi pakaianmu.',
              ),

              const SizedBox(height: 25),

              dropdownPakaian(
                judul: 'Atasan',
                nilai: atasanId,
                daftar: daftar,
                onChanged: (nilai) {
                  setState(() {
                    atasanId = nilai;
                  });
                },
              ),

              dropdownPakaian(
                judul: 'Bawahan',
                nilai: bawahanId,
                daftar: daftar,
                onChanged: (nilai) {
                  setState(() {
                    bawahanId = nilai;
                  });
                },
              ),

              dropdownPakaian(
                judul: 'Alas Kaki',
                nilai: alasKakiId,
                daftar: daftar,
                onChanged: (nilai) {
                  setState(() {
                    alasKakiId = nilai;
                  });
                },
              ),

              const SizedBox(height: 10),

              Card(
                color: Colors.white,
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(
                            Icons.favorite,
                            color: Colors.pink,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Preview Outfit',
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const Divider(height: 25),

                      itemPreview('Atasan', atasan),
                      itemPreview('Bawahan', bawahan),
                      itemPreview('Alas Kaki', alasKaki),

                      const SizedBox(height: 10),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed:
                              atasan != null &&
                                      bawahan != null &&
                                      alasKaki != null
                                  ? buatOutfit
                                  : null,
                          icon: const Icon(Icons.check),
                          label: const Text('Buat Outfit'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.pink,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.all(14),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}