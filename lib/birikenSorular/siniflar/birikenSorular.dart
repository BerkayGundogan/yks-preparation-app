class SoruModel {
  final int? id;
  final String dersAdi;
  final String imagePath;
  final String baslik;
  final String tarih;

  SoruModel({
    this.id,
    required this.dersAdi,
    required this.imagePath,
    required this.baslik,
    required this.tarih,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'dersAdi': dersAdi,
      'imagePath': imagePath,
      'baslik': baslik,
      'tarih': tarih,
    };
  }

  factory SoruModel.fromMap(Map<String, dynamic> map) {
    return SoruModel(
      id: map['id'],
      dersAdi: map['dersAdi'],
      imagePath: map['imagePath'],
      baslik: map['baslik'],
      tarih: map['tarih'],
    );
  }
}

