import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false, // Debug bandını kaldırır
      theme: ThemeData(
        primarySwatch: Colors.blue,
        // Yeni Flutter sürümlerinde Material 3 varsayılan olabilir,
        // renkleri daha canlı görmek için useMaterial3: true ekleyebilirsiniz.
        useMaterial3: true, 
      ),
      home: MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  MyHomePage({Key? key, this.title}) : super(key: key);

  final String? title;

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  int? sayi1;
  int? sayi2;

  String? isim;
  List<String?>? ogrenciler;
  int? toplam;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _toplamaIslemiYap() {
    if (sayi1 != null && sayi2 != null) {
      toplam = sayi1! + sayi2!;
      setState(() {});
    }
  }

  void _kullaniciKaydet() {
    if (isim != null && isim!.length > 3) {
      print(isim);
      print("kullanıcı kayıt edildi");
    }
  }

  @override
  Widget build(BuildContext context) {
    // ogrenciler listesi başlatılmadığı (initialize) için bu satır işlevsizdir, 
    // ancak hata vermez.
    ogrenciler?.add(null); 

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title ?? "Başlık Yok"), // Title null gelirse varsayılan metin
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'You have pushed the button this many times:',
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      keyboardType: TextInputType.number, // Sadece sayı klavyesi açar
                      decoration: InputDecoration(
                        labelText: "birinci sayı",
                        border: OutlineInputBorder(),
                      ),
                      // DÜZELTME: int.parse yerine int.tryParse kullanıldı.
                      // Kullanıcı harf girerse uygulama çökmez.
                      onChanged: (d) => sayi1 = int.tryParse(d),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: TextField(
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: "ikinci sayı",
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (d) => sayi2 = int.tryParse(d),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                decoration: InputDecoration(
                  labelText: "İsim",
                  border: OutlineInputBorder(),
                ),
                onChanged: (val) {
                  isim = val;
                },
              ),
            ),
            Text(
              '$_counter',
              // HATA DÜZELTİLDİ: headline4 -> headlineMedium
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Text(
              'toplam: ${toplam ?? 0}', // Toplam null ise 0 göster
              // HATA DÜZELTİLDİ: headline4 -> headlineMedium
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _toplamaIslemiYap,
        tooltip: 'Topla',
        child: Icon(Icons.add),
      ),
    );
  }
}