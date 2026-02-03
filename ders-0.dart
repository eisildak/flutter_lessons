import 'package:flutter/material.dart';

abstract class Cokgen {
  // HATA 2 DÜZELTME: Değerleri sonradan atanacağı için '?' ile null olabilir yaptık.
  int? kenarSayisi; 
  List kenarlar; 
  double? alan; 
  double? cevre; // int yerine genel kullanım için double yaptık
  bool duzgunMu;
  
  // HATA 2 DÜZELTME: Constructor'da 'this' kullanarak değişkenleri eşitledik.
  Cokgen(this.kenarlar, this.duzgunMu) {
    print("Yeni ${kenarlar.length} kenarlı bir çokgen oluşturuldu");
  }

  alanHesapla();
  
  cevreHesapla() {
    // tüm kenarlar toplanacak
  }
  
  bool operator ==(Object baskaCokgen) {
    if (baskaCokgen is Cokgen) {
       return cevre == baskaCokgen.cevre;
    }
    return false;
  }  
}


abstract class Ucgen extends Cokgen {
  @override
  int? kenarSayisi = 3;

  // super ile üst sınıfa veri gönderiyoruz
  Ucgen(List kenarlar, bool duzgun): super(kenarlar, duzgun) {
    print("Yeni bir üçgen oluşturuldu");
  }  
}

class EsKenarUcgen extends Ucgen {  
  EsKenarUcgen(int ku) : super([ku, ku, ku], true) {
    print("Yeni bir eşkenar üçgen oluşturuldu");
  }  
  
  @override
  cevreHesapla() {
    // List içindeki elemanlar dynamic olduğu için (int) olarak belirttik
    cevre = (kenarlar.first as int) * 3.0;
    print("çevre hesaplandı");
  }

  @override
  alanHesapla() {
    int kenar = kenarlar.first as int;
    alan =  ((kenar * kenar) * 1.73) / 4;
    print("Alan hesaplandı");
  }  
}

// Alan null olabileceği için dönüş tipi double? oldu
double? cokgeninAlaniniHesap(Cokgen alanHesaplanacakCokgen) {
  print("Alan hesaplandı (fonksiyon içinden)");
  return alanHesaplanacakCokgen.alan;
}

class Sayi {
  // HATA 2 DÜZELTME: Değişkeni null olamaz yapıp constructor'da atadık.
  int s;
  
  Sayi(this.s); // Kısa kullanım
  
  String operator +(int b) {
    return (s * b - b).toString();
  }
}

void main() {
  runApp(MyApp());
  
  EsKenarUcgen aaa = EsKenarUcgen(5);

  // Dikkat: Burada henüz hesaplama fonksiyonunu çağırmadığınız için null dönebilir.
  cokgeninAlaniniHesap(aaa);

  aaa.cevreHesapla();
  print("Çevre: ${aaa.cevre}");
  
  aaa.alanHesapla();
  print("Alan: ${aaa.alan}");
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final String title;
  // Key? nullable yapıldı
  MyHomePage({Key? key, required this.title}) : super(key: key);

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'You have pushed the button this many times:',
            ),
            Text(
              '$_counter',
              // HATA 1 DÜZELTME: headline4 yerine headlineMedium kullanıldı
              style: Theme.of(context).textTheme.headlineMedium, 
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: Icon(Icons.add),
      ),
    );
  }
}