class Bencana {
  final int id;
  final String namaBencana;
  final String lokasi;
  final String tanggal;
  final String deskripsi;

  Bencana({
    required this.id,
    required this.namaBencana,
    required this.lokasi,
    required this.tanggal,
    required this.deskripsi,
  });

  factory Bencana.fromJson(Map<String, dynamic> json) {
    return Bencana(
      id: json['id'],
      namaBencana: json['nama_bencana'],
      lokasi: json['lokasi'],
      tanggal: json['tanggal'],
      deskripsi: json['deskripsi'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nama_bencana': namaBencana,
      'lokasi': lokasi,
      'tanggal': tanggal,
      'deskripsi': deskripsi,
    };
  }
}
