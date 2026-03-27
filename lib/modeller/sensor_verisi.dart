/**ileride LoRa üzerinden gelen verileri ekranla kolayca bağlayabilmek için bu kodu yazıyorum */

// Bu dosya, sensörlerden gelecek verilerin kutu şablonudur.
class SensorVerisi {
  final String baslik;
  final String deger;
  final String birim;
  final bool tehlikeVarMi;

  SensorVerisi({
    required this.baslik,
    required this.deger,
    required this.birim,
    this.tehlikeVarMi = false,
  });
}