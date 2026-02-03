import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

Function islem1 = () => print("İşlem1 gerçekleştirildi");

void islem2() {
  islem1.call();
  print("İşlem2 gerçekleştirildi");
}

class SayfaIskeleti extends Scaffold {
  SayfaIskeleti({
    // HATA 1 DÜZELTME: Null olabilir değişkenlere '?' eklendi
    Key? anahtar, 
    PreferredSizeWidget? ustBar,
    Widget? icKisim,
    Widget? yuzenDugme,
    FloatingActionButtonLocation? yuzenDugmeKonumu,
    FloatingActionButtonAnimator? yuzenDugmeHareketlendirici,
    List<Widget>? kaliciAltDugmeler,
    Widget? cekmece,
    Widget? sagCekmece,
    Widget? altYonlendirmeBar,
    Widget? altNotKagidi,
    Color? arkaPlanRengi,
    bool? altIcDegisirseBoyutuDegistir,
    // HATA 2 DÜZELTME: Varsayılan değerler için ':' yerine '=' kullanıldı
    bool oncelik = true, 
    DragStartBehavior suruklemeBaslamaDavranisi = DragStartBehavior.start,
    bool icKisimGenisleme = false,
    bool icKisimUstBarinAltinaGenislet = false,
    Color? cekmeceOrtuRenki,
    double? cekmeceSuruklemeKenarKalinlik,
    bool cekmeceSurukleyerekAc = true,
    bool sagCekmeceSurukleyerekAc = true,
  }) : super(
          key: anahtar,
          appBar: ustBar,
          body: icKisim,
          floatingActionButton: yuzenDugme,
          floatingActionButtonLocation: yuzenDugmeKonumu,
          floatingActionButtonAnimator: yuzenDugmeHareketlendirici,
          persistentFooterButtons: kaliciAltDugmeler,
          drawer: cekmece,
          endDrawer: sagCekmece,
          bottomNavigationBar: altYonlendirmeBar,
          bottomSheet: altNotKagidi,
          backgroundColor: arkaPlanRengi,
          resizeToAvoidBottomInset: altIcDegisirseBoyutuDegistir,
          primary: oncelik,
          drawerDragStartBehavior: suruklemeBaslamaDavranisi,
          extendBody: icKisimGenisleme,
          extendBodyBehindAppBar: icKisimUstBarinAltinaGenislet,
          drawerScrimColor: cekmeceOrtuRenki,
          drawerEdgeDragWidth: cekmeceSuruklemeKenarKalinlik,
          drawerEnableOpenDragGesture: cekmeceSurukleyerekAc,
          endDrawerEnableOpenDragGesture: sagCekmeceSurukleyerekAc,
        );
}

String metinOlusturanIslem1() {
  return "geri döndürülen metin";
}

String metinOlusturanIslem() => "geri döndürülen metin";

void main() => runApp(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SayfaIskeleti(
          ustBar: AppBar(title: Text("Uygulamamın ilk sayfasi")),
          icKisim: Center(child: Text("Merhabalar hoş geldiniz")), // Center eklendi, daha düzgün görünür
          yuzenDugme: ElevatedButton(
            onPressed: () {
              islem2();
              print("Anonim işlem gerçekleştirildi.");
            },
            child: Icon(Icons.alarm_add),
          ),
          yuzenDugmeKonumu: FloatingActionButtonLocation.centerFloat,
          arkaPlanRengi: Colors.blueGrey.shade100,
          cekmece: Drawer(),
          sagCekmece: Drawer(),
          cekmeceSurukleyerekAc: false,
          sagCekmeceSurukleyerekAc: false,
        ),
      ),
    );