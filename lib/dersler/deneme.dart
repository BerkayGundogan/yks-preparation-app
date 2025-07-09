class Deneme {
  final String? userId;
  final int? id;
  final String? ad;
  final String sinavTuru;
  final String? alan;
  final String tarih;
  final double? turkce, sosyal, matematik, fen;
  final double? edebiyat, sosyal1, sosyal2, fizik, kimya, biyoloji;

  Deneme({
    this.userId,
    this.id,
    this.ad,
    required this.sinavTuru,
    this.alan,
    required this.tarih,
    this.turkce,
    this.sosyal,
    this.matematik,
    this.fen,
    this.edebiyat,
    this.sosyal1,
    this.sosyal2,
    this.fizik,
    this.kimya,
    this.biyoloji,
  });

  factory Deneme.fromMap(Map<String, dynamic> map) {
    return Deneme(
      userId: map['userId'] as String?,
      id: map['id'] as int?,
      ad: map['ad'] as String?,
      sinavTuru: map['sinavTuru'] as String,
      alan: map['alan'] as String?,
      tarih: map['tarih'] as String,
      turkce: (map['turkce'] as num?)?.toDouble(),
      sosyal: (map['sosyal'] as num?)?.toDouble(),
      matematik: (map['matematik'] as num?)?.toDouble(),
      fen: (map['fen'] as num?)?.toDouble(),
      edebiyat: (map['edebiyat'] as num?)?.toDouble(),
      sosyal1: (map['sosyal1'] as num?)?.toDouble(),
      sosyal2: (map['sosyal2'] as num?)?.toDouble(),
      fizik: (map['fizik'] as num?)?.toDouble(),
      kimya: (map['kimya'] as num?)?.toDouble(),
      biyoloji: (map['biyoloji'] as num?)?.toDouble(),
    );
  }
}
