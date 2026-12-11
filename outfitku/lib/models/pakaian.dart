class Pakaian {
  final int? id;
  final String nama;
  final String kategori;
  final String warna;
  final String? foto;

  Pakaian({
    this.id,
    required this.nama,
    required this.kategori,
    required this.warna,
    this.foto,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'kategori': kategori,
      'warna': warna,
      'foto': foto,
    };
  }

  factory Pakaian.fromMap(Map<String, dynamic> map) {
    return Pakaian(
      id: map['id'] as int?,
      nama: map['nama'] as String,
      kategori: map['kategori'] as String,
      warna: map['warna'] as String,
      foto: map['foto'] as String?,
    );
  }
}