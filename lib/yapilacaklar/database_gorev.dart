class Gorev {
  final int? id;
  final String metin;
  final bool tamamlandi;

  Gorev({this.id, required this.metin, this.tamamlandi = false});

  factory Gorev.fromMap(Map<String, dynamic> map) {
    return Gorev(
      id: map['id'],
      metin: map['metin'],
      tamamlandi: map['tamamlandi'] == 1,
    );
  }

  Map<String, dynamic> toMap() {
    return {'id': id, 'metin': metin, 'tamamlandi': tamamlandi ? 1 : 0};
  }
}
