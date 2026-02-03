import 'package:flutter/material.dart';

void islem() {
  print("İşlem gerçekleştirildi");
}

void main() {
  // flutter uygulamamı çalıştıracak fonksiyonu çağırıyorum

  runApp(
    // tüm uygulamamı temsil edecek bir widget olarak materialapp widgetından bir örnek çağırdık
    MaterialApp(
      debugShowCheckedModeBanner: false,
      // scaffold => sayfa kalıbı
      home: Scaffold(
        appBar: AppBar(
          title: Text("İlk Uygulamamın Başlığı"),
        ),
        body: Text("Sayfanın iç kısmı"),
        floatingActionButton: FloatingActionButton(
          onPressed: islem,
          child: Icon(Icons.add),
          backgroundColor: Colors.orange,
        ),
      ),
    ),
  );
}
