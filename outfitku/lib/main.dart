
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

import 'models/pakaian.dart';
import 'providers/pakaian_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    ChangeNotifierProvider(
      create: (_) => PakaianProvider(),
      child: const OutfitKu(),
    ),
  );
}

class OutfitKu extends StatelessWidget {
  const OutfitKu({super.key});

  @override
  Widget build(BuildContext context) {
    const pink = Color(0xFFE88EAE);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'OutfitKu',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: pink,
          primary: pink,
          surface: const Color(0xFFFFFAFC),
        ),
        scaffoldBackgroundColor: const Color(0xFFFFF7FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFFF7FA),
          foregroundColor: Color(0xFF49333D),
          elevation: 0,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 2,
          shadowColor: Colors.pinkAccent.withOpacity(0.08),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
      home: const Beranda(),
    );
  }
}

// ================= BERANDA =================

class Beranda extends StatelessWidget {
  const Beranda({super.key});

  static const pink = Color(0xFFE88EAE);
  static const pinkTua = Color(0xFFB95F82);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Consumer<PakaianProvider>(
          builder: (context, provider, child) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.asset(
                          'assets/logo.png',
                          width: 55,
                          height: 55,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'OutfitKu',
                              style: TextStyle(
                                fontSize: 23,
                                fontWeight: FontWeight.bold,
                                color: pinkTua,
                              ),
                            ),
                            Text(
                              'Your Style, Your Collection.',
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const CircleAvatar(
                        backgroundColor: Color(0xFFFCE1EB),
                        child: Icon(
                          Icons.person_rounded,
                          color: pinkTua,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 28),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFFF5B7CD),
                          Color(0xFFE88EAE),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'HELLO, FASHION LOVER!',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            letterSpacing: 1.2,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Tampil Cantik\nSetiap Hari!',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 27,
                            height: 1.3,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Atur pakaianmu dan temukan gaya terbaikmu.',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                          ),
                        ),
                        SizedBox(height: 18),
                        Text(
                          'Discover Your Style  ♡',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(13),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFCE1EB),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: const Icon(
                            Icons.checkroom_rounded,
                            color: pinkTua,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Koleksi Pakaian',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${provider.daftarPakaian.length} pakaian tersimpan',
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.favorite, color: pink),
                      ],
                    ),
                  ),

                  const SizedBox(height: 27),

                  const Text(
                    'Menu Utama',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF49333D),
                    ),
                  ),

                  const SizedBox(height: 15),

                  _menuCard(
                    icon: Icons.checkroom_rounded,
                    title: 'Koleksi Pakaian',
                    subtitle: 'Simpan dan kelola pakaianmu',
                    warna: const Color(0xFFFCE1EB),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const HalamanKoleksi(),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 14),

                  _menuCard(
                    icon: Icons.calendar_month_rounded,
                    title: 'Outfit Planner',
                    subtitle: 'Rencanakan gaya pakaian harianmu',
                    warna: const Color(0xFFEDE4FA),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const HalamanPlanner(),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 25),

                  const Center(
                    child: Text(
                      'Made with ♡ by OutfitKu',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _menuCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color warna,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(17),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: warna,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(
                  icon,
                  color: pinkTua,
                  size: 28,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: pinkTua,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= HALAMAN KOLEKSI =================

class HalamanKoleksi extends StatefulWidget {
  const HalamanKoleksi({super.key});

  @override
  State<HalamanKoleksi> createState() => _HalamanKoleksiState();
}

class _HalamanKoleksiState extends State<HalamanKoleksi> {
  final namaController = TextEditingController();
  final kategoriController = TextEditingController();
  final warnaController = TextEditingController();

  final ImagePicker picker = ImagePicker();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<PakaianProvider>().ambilPakaian();
      }
    });
  }

  @override
  void dispose() {
    namaController.dispose();
    kategoriController.dispose();
    warnaController.dispose();
    super.dispose();
  }

  // MENYIMPAN FOTO KE PENYIMPANAN APLIKASI

  Future<String> simpanFoto(String path) async {
    final direktori = await getApplicationDocumentsDirectory();

    final ekstensi = p.extension(path).isNotEmpty
        ? p.extension(path)
        : '.jpg';

    final namaFile =
        '${DateTime.now().microsecondsSinceEpoch}$ekstensi';

    final lokasiBaru = p.join(direktori.path, namaFile);

    final fileBaru = await File(path).copy(lokasiBaru);

    return fileBaru.path;
  }

  // FORM TAMBAH DAN EDIT PAKAIAN

  void bukaForm({Pakaian? pakaian}) {
    namaController.text = pakaian?.nama ?? '';
    kategoriController.text = pakaian?.kategori ?? '';
    warnaController.text = pakaian?.warna ?? '';

    // State foto khusus untuk form yang sedang dibuka.
    String? fotoForm = pakaian?.foto;
    bool sedangMemuat = false;

    final sedangEdit = pakaian != null;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (contextDialog, ubahTampilan) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
              ),
              title: Text(
                sedangEdit ? 'Edit Pakaian' : 'Tambah Pakaian',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // AREA PILIH DAN PREVIEW FOTO
                    GestureDetector(
                      onTap: sedangMemuat
                          ? null
                          : () async {
                              try {
                                final XFile? foto =
                                    await picker.pickImage(
                                  source: ImageSource.gallery,
                                  imageQuality: 85,
                                );

                                if (foto == null) return;

                                final file = File(foto.path);

                                if (!await file.exists()) {
                                  if (!mounted) return;

                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'File foto tidak ditemukan.',
                                      ),
                                    ),
                                  );
                                  return;
                                }

                                if (!contextDialog.mounted) return;

                                ubahTampilan(() {
                                  fotoForm = foto.path;
                                });
                              } catch (e) {
                                if (!mounted) return;

                                ScaffoldMessenger.of(context)
                                    .showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Gagal memilih foto: $e',
                                    ),
                                  ),
                                );
                              }
                            },
                      child: Container(
                        height: 170,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFCE1EB),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: const Color(0xFFF5B7CD),
                          ),
                        ),
                        child: fotoForm == null
                            ? const Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.add_a_photo,
                                    size: 42,
                                    color: Colors.pink,
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    'Pilih Foto Pakaian',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    'Ketuk untuk membuka galeri',
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              )
                            : ClipRRect(
                                borderRadius: BorderRadius.circular(15),
                                child: Image.file(
                                  File(fotoForm!),
                                  key: ValueKey(fotoForm),
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                  errorBuilder:
                                      (context, error, stackTrace) {
                                    return const Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.broken_image,
                                          size: 40,
                                          color: Colors.red,
                                        ),
                                        SizedBox(height: 8),
                                        Text(
                                          'Foto gagal ditampilkan',
                                        ),
                                        Text(
                                          'Coba pilih foto lain',
                                          style: TextStyle(
                                            fontSize: 11,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                              ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    TextField(
                      controller: namaController,
                      decoration: const InputDecoration(
                        labelText: 'Nama Pakaian',
                        prefixIcon: Icon(Icons.checkroom),
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 12),

                    TextField(
                      controller: kategoriController,
                      decoration: const InputDecoration(
                        labelText: 'Kategori',
                        prefixIcon: Icon(Icons.category),
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 12),

                    TextField(
                      controller: warnaController,
                      decoration: const InputDecoration(
                        labelText: 'Warna',
                        prefixIcon: Icon(Icons.palette),
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              ),

              actions: [
                TextButton(
                  onPressed: sedangMemuat
                      ? null
                      : () => Navigator.pop(dialogContext),
                  child: const Text('Batal'),
                ),

                ElevatedButton(
                  onPressed: sedangMemuat
                      ? null
                      : () async {
                          if (namaController.text.trim().isEmpty ||
                              kategoriController.text.trim().isEmpty ||
                              warnaController.text.trim().isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Semua kolom harus diisi!',
                                ),
                              ),
                            );
                            return;
                          }

                          ubahTampilan(() {
                            sedangMemuat = true;
                          });

                          try {
                            final provider =
                                context.read<PakaianProvider>();

                            String? lokasiFoto = pakaian?.foto;

                            if (fotoForm != null &&
                                fotoForm != pakaian?.foto) {
                              lokasiFoto = await simpanFoto(fotoForm!);
                            }

                            final data = Pakaian(
                              id: pakaian?.id,
                              nama: namaController.text.trim(),
                              kategori: kategoriController.text.trim(),
                              warna: warnaController.text.trim(),
                              foto: lokasiFoto,
                            );

                            if (sedangEdit) {
                              await provider.ubah(data);
                            } else {
                              await provider.tambah(data);
                            }

                            if (!mounted ||
                                !dialogContext.mounted) {
                              return;
                            }

                            Navigator.pop(dialogContext);

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  sedangEdit
                                      ? 'Pakaian berhasil diperbarui!'
                                      : 'Pakaian berhasil ditambahkan!',
                                ),
                              ),
                            );
                          } catch (e) {
                            if (!mounted ||
                                !dialogContext.mounted) {
                              return;
                            }

                            ubahTampilan(() {
                              sedangMemuat = false;
                            });

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Gagal menyimpan pakaian: $e',
                                ),
                              ),
                            );
                          }
                        },
                  child: sedangMemuat
                      ? const SizedBox(
                          height: 18,
                          width: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                      : Text(
                          sedangEdit
                              ? 'Simpan Perubahan'
                              : 'Simpan',
                        ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // KONFIRMASI HAPUS

  Future<void> konfirmasiHapus(Pakaian pakaian) async {
    final setuju = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Hapus Pakaian?'),
          content: Text(
            'Apakah kamu yakin ingin menghapus ${pakaian.nama}?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );

    if (!mounted || setuju != true || pakaian.id == null) {
      return;
    }

    try {
      await context.read<PakaianProvider>().hapus(pakaian.id!);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pakaian berhasil dihapus!'),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal menghapus pakaian: $e'),
        ),
      );
    }
  }

  // TAMPILAN KOLEKSI

  @override
  Widget build(BuildContext context) {
    const pink = Color(0xFFE88EAE);
    const pinkTua = Color(0xFFB95F82);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Koleksi Pakaian',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Consumer<PakaianProvider>(
        builder: (context, provider, child) {
          final daftar = provider.daftarPakaian;

          if (daftar.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFCE1EB),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Icon(
                      Icons.checkroom_rounded,
                      size: 65,
                      color: pinkTua,
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Koleksimu masih kosong',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF49333D),
                    ),
                  ),
                  const SizedBox(height: 7),
                  const Text(
                    'Yuk, tambahkan pakaian pertamamu!',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 10, 18, 15),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Semua Pakaian',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF49333D),
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 13,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFCE1EB),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${daftar.length} item',
                        style: const TextStyle(
                          color: pinkTua,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.fromLTRB(14, 0, 14, 90),
                  itemCount: daftar.length,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 13,
                    mainAxisSpacing: 15,
                    childAspectRatio: 0.70,
                  ),
                  itemBuilder: (context, index) {
                    final item = daftar[index];

                    return Card(
                      elevation: 2,
                      shadowColor: pink.withOpacity(0.15),
                      color: Colors.white,
                      clipBehavior: Clip.antiAlias,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: SizedBox(
                              width: double.infinity,
                              child: item.foto != null &&
                                      item.foto!.isNotEmpty
                                  ? Image.file(
                                      File(item.foto!),
                                      fit: BoxFit.cover,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                        return Container(
                                          color: const Color(0xFFFCE1EB),
                                          child: const Center(
                                            child: Icon(
                                              Icons.checkroom_rounded,
                                              size: 55,
                                              color: pinkTua,
                                            ),
                                          ),
                                        );
                                      },
                                    )
                                  : Container(
                                      color: const Color(0xFFFCE1EB),
                                      child: const Center(
                                        child: Icon(
                                          Icons.checkroom_rounded,
                                          size: 55,
                                          color: pinkTua,
                                        ),
                                      ),
                                    ),
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.fromLTRB(
                              10, 9, 10, 0,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.nama,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF49333D),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item.kategori,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: Colors.grey,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  item.warna,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: pinkTua,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.only(
                              left: 5,
                              right: 5,
                              bottom: 3,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                IconButton(
                                  visualDensity: VisualDensity.compact,
                                  tooltip: 'Edit',
                                  icon: const Icon(
                                    Icons.edit_rounded,
                                    color: Colors.blue,
                                    size: 20,
                                  ),
                                  onPressed: () {
                                    bukaForm(pakaian: item);
                                  },
                                ),
                                IconButton(
                                  visualDensity: VisualDensity.compact,
                                  tooltip: 'Hapus',
                                  icon: const Icon(
                                    Icons.delete_outline_rounded,
                                    color: Colors.red,
                                    size: 20,
                                  ),
                                  onPressed: () {
                                    konfirmasiHapus(item);
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: pink,
        foregroundColor: Colors.white,
        onPressed: () => bukaForm(),
        icon: const Icon(Icons.add),
        label: const Text(
          'Tambah Pakaian',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

// ================= OUTFIT PLANNER =================

class HalamanPlanner extends StatelessWidget {
  const HalamanPlanner({super.key});

  @override
  Widget build(BuildContext context) {
    const pinkTua = Color(0xFFB95F82);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Outfit Planner',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Consumer<PakaianProvider>(
        builder: (context, provider, child) {
          if (provider.daftarPakaian.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.calendar_month,
                    size: 75,
                    color: Colors.pink,
                  ),
                  SizedBox(height: 15),
                  Text(
                    'Belum ada pakaian untuk direncanakan.',
                  ),
                  Text('Tambahkan pakaian terlebih dahulu.'),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(15),
            itemCount: provider.daftarPakaian.length,
            itemBuilder: (context, index) {
              final item = provider.daftarPakaian[index];

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                color: Colors.white,
                child: ListTile(
                  contentPadding: const EdgeInsets.all(12),
                  leading: item.foto != null &&
                          item.foto!.isNotEmpty
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.file(
                            File(item.foto!),
                            width: 55,
                            height: 55,
                            fit: BoxFit.cover,
                            errorBuilder:
                                (context, error, stackTrace) {
                              return const Icon(
                                Icons.favorite,
                                color: Colors.pink,
                                size: 35,
                              );
                            },
                          ),
                        )
                      : const Icon(
                          Icons.favorite,
                          color: Colors.pink,
                          size: 35,
                        ),
                  title: Text(
                    item.nama,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    '${item.kategori} - ${item.warna}',
                  ),
                  trailing: const Icon(
                    Icons.check_circle_outline,
                    color: pinkTua,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
