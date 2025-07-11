class DogruYanlisNet {
  final int dogru;
  final int yanlis;
  final int bos;
  final int adet;

  DogruYanlisNet(this.dogru, this.yanlis, this.bos, this.adet);

  Map<String, dynamic> toMap() => {
    'dogru': dogru,
    'yanlis': yanlis,
    'bos': bos,
    'adet': adet,
  };

  double net() => dogru - (yanlis / 4.0);

  static DogruYanlisNet fromMap(Map<String, dynamic> map) {
    return DogruYanlisNet(
      map['dogru'] ?? 0,
      map['yanlis'] ?? 0,
      map['bos'] ?? 0,
      map['adet'] ?? 0,
    );
  }
}

class Deneme {
  final String? userId;
  final String? ad;
  final String sinavTuru;
  final String? alan;
  final String tarih;

  final DogruYanlisNet? turkce;
  final DogruYanlisNet? sosyal;
  final DogruYanlisNet? matematik;
  final DogruYanlisNet? fen;
  final DogruYanlisNet? edebiyat;
  final DogruYanlisNet? sosyal1;
  final DogruYanlisNet? sosyal2;
  final DogruYanlisNet? fizik;
  final DogruYanlisNet? kimya;
  final DogruYanlisNet? biyoloji;

  Deneme({
    required this.userId,
    required this.ad,
    required this.sinavTuru,
    required this.alan,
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

  Map<String, dynamic> toMap() => {
    'userId': userId,
    'ad': ad,
    'sinavTuru': sinavTuru,
    'alan': alan,
    'tarih': tarih,
    'turkce': turkce?.toMap(),
    'sosyal': sosyal?.toMap(),
    'matematik': matematik?.toMap(),
    'fen': fen?.toMap(),
    'edebiyat': edebiyat?.toMap(),
    'sosyal1': sosyal1?.toMap(),
    'sosyal2': sosyal2?.toMap(),
    'fizik': fizik?.toMap(),
    'kimya': kimya?.toMap(),
    'biyoloji': biyoloji?.toMap(),
  };
  static Deneme fromMap(Map<String, dynamic> map) {
  return Deneme(
    userId: map['userId'],
    ad: map['ad'],
    sinavTuru: map['sinavTuru'],
    alan: map['alan'],
    tarih: map['tarih'],
    turkce: map['turkce'] != null ? DogruYanlisNet.fromMap(map['turkce']) : null,
    sosyal: map['sosyal'] != null ? DogruYanlisNet.fromMap(map['sosyal']) : null,
    matematik: map['matematik'] != null ? DogruYanlisNet.fromMap(map['matematik']) : null,
    fen: map['fen'] != null ? DogruYanlisNet.fromMap(map['fen']) : null,
    edebiyat: map['edebiyat'] != null ? DogruYanlisNet.fromMap(map['edebiyat']) : null,
    sosyal1: map['sosyal1'] != null ? DogruYanlisNet.fromMap(map['sosyal1']) : null,
    sosyal2: map['sosyal2'] != null ? DogruYanlisNet.fromMap(map['sosyal2']) : null,
    fizik: map['fizik'] != null ? DogruYanlisNet.fromMap(map['fizik']) : null,
    kimya: map['kimya'] != null ? DogruYanlisNet.fromMap(map['kimya']) : null,
    biyoloji: map['biyoloji'] != null ? DogruYanlisNet.fromMap(map['biyoloji']) : null,
  );
}

}
