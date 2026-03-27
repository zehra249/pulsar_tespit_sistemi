/**Bu dosya, kurtarma ekibinin enkaz başında gördüğü o "Dijital Triyaj" ekranıdır.* 

  Neden Bu Tasarımı Yapıyoruz?
PULSAR projesinde belirttiğin "Dijital Triyaj" mantığını kuruyoruz. 
Kurtarma ekipleri enkaza yaklaştıkça sinyal gücünün (RSSI) arttığını bu kartlar üzerinden görecekler.
 */
import 'dart:async'; // Zamanlayıcı (Timer) için
import 'package:flutter/material.dart';

class KurtarmaMerkezi extends StatefulWidget {
  const KurtarmaMerkezi({super.key});

  @override
  State<KurtarmaMerkezi> createState() => _KurtarmaMerkeziState();
}

class _KurtarmaMerkeziState extends State<KurtarmaMerkezi> {
  // --- Sensör Verileri (Değişkenler) ---
  double sicaklik = 22.0;
  int sinyalGucu = -95;
  bool hareketVarMi = false;
  double gazSeviyesi = 20.0; // MQ-2 Gaz sensörü başlangıç değeri

  @override
  void initState() {
    super.initState();
    // 2 saniyede bir verileri güncelleyen döngü
    Timer.periodic(const Duration(seconds: 2), (timer) {
      if (mounted) {
        setState(() {
          // Rastgele veri değişimleri (Simülasyon)
          sicaklik = 22 + (timer.tick % 8) * 0.4;
          sinyalGucu = -85 - (timer.tick % 15);
          hareketVarMi = !hareketVarMi;
          
          // Gaz seviyesi 10 ile 70 arasında gidip gelsin
          gazSeviyesi = 15 + (timer.tick % 55).toDouble();
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("PULSAR | CANLI SAHA VERİSİ"),
        backgroundColor: Colors.orange[900],
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // 1. YAŞAM BELİRTİSİ (HLK-LD2410 Radar)
            _sensorKarti(
              "YAŞAM BELİRTİSİ",
              hareketVarMi ? "HAREKET ALGILANDI" : "TARANIYOR...",
              Icons.favorite,
              hareketVarMi ? Colors.red : Colors.grey,
            ),
            const SizedBox(height: 12),

            // 2. GAZ SEVİYESİ (MQ-2 Sensörü)
            // Gaz 50'den yüksekse tehlike rengi (Kırmızı), değilse Güvenli (Mavi)
            _sensorKarti(
              "GAZ DURUMU",
              gazSeviyesi > 50 ? "TEHLİKE: GAZ SIZINTISI!" : "SEVİYE NORMAL",
              Icons.gas_meter,
              gazSeviyesi > 50 ? Colors.red : Colors.blue,
            ),
            const SizedBox(height: 12),

            // 3. SICAKLIK (DHT22 Sensörü)
            _sensorKarti(
              "ORTAM SICAKLIĞI",
              "${sicaklik.toStringAsFixed(1)} °C",
              Icons.thermostat,
              Colors.orange,
            ),
            const SizedBox(height: 12),

            // 4. LORA BAĞLANTISI (Heltec V3)
            _sensorKarti(
              "LORA SİNYAL GÜCÜ",
              "$sinyalGucu dBm",
              Icons.cell_tower,
              Colors.green,
            ),
            
            const Divider(height: 40, color: Colors.orange),
            
            const Text(
              "PULSAR TERMINAL v1.0 | Aktif Tarama",
              style: TextStyle(color: Colors.grey, fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }

  // Sensör Kartı Tasarım Şablonu
  Widget _sensorKarti(String baslik, String deger, IconData ikon, Color renk) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: renk.withOpacity(0.4), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: renk.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        leading: Icon(ikon, color: renk, size: 35),
        title: Text(baslik, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        subtitle: Text(
          deger,
          style: TextStyle(color: renk, fontSize: 19, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}