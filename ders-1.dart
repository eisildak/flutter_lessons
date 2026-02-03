// ÇÖZÜM BURADA: Bu satır olmazsa Text, Color, TextStyle vb. çalışmaz.
import 'package:flutter/material.dart'; 

// Hata 4'ün çözümü: Dart uygulamaları bir main fonksiyonuna ihtiyaç duyar.
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Widget'ımızı test edelim
              YaziWidget.kirmizi("Kırmızı Başlık"),
              YaziWidget.renkli(yazi: "Mavi Yazı", renk: Colors.blue),
            ],
          ),
        ),
      ),
    );
  }
}

class YaziWidget extends Text {
  // Standart Constructor
  YaziWidget(String yazi) : super(yazi);

  // İsimlendirilmiş Constructor (Kırmızı)
  YaziWidget.kirmizi([String yazi = "varsayılan bir değer"])
      : super(yazi, style: TextStyle(color: Colors.red));

  // İsimlendirilmiş Constructor (Renkli)
  YaziWidget.renkli({required String yazi, required Color renk})
      : super(yazi, style: TextStyle(color: renk));

  // İsimlendirilmiş Constructor (Detaylı)
  YaziWidget.renkliBoyutluInce(String yazi,
      {Color? renk, double? yaziBoyutu, FontWeight? incelik})
      : super(yazi,
            style: TextStyle(
                color: renk, fontSize: yaziBoyutu, fontWeight: incelik));
}