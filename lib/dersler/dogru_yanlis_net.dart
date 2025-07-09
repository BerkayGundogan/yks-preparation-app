abstract class DogruYanlisNet {
  int dogru;
  int yanlis;
  int bos;
  final int adet;

  DogruYanlisNet(this.dogru, this.yanlis, this.bos, this.adet);

  double net() => dogru - (yanlis / 4.0);

  bool toplamUygunMu() => (dogru + yanlis + bos) <= adet;

  String? hataMesaji() {
    int toplam = dogru + yanlis + bos;
    if (toplam > adet) {
      return "Toplam soru sayısı ($toplam), izin verilen sınırı ($adet) aşıyor.";
    }
    return null;
  }
}
