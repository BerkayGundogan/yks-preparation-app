class Not {
  final int? id;
  final String baslik;
  final String icerik;
  final int dersId;  // Yeni eklenen dersId alanı

  Not({
    this.id,
    required this.baslik,
    required this.icerik,
    required this.dersId,  // Ders ID'si
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'baslik': baslik,
      'icerik': icerik,
      'dersId': dersId,  // Map'e dersId ekleniyor
    };
  }

  factory Not.fromMap(Map<String, dynamic> map) {
    return Not(
      id: map['id'],
      baslik: map['baslik'],
      icerik: map['icerik'],
      dersId: map['dersId'],  // Ders ID'si alınıyor
    );
  }
}
