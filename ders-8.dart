7 Mart (24.Bölüm) İşlenen Konular

*StatelessWidget ve StatefulWidget konusu işlendi
State = Durum, less = olumsuzluk anlamına gelir. Yani StatelessWidget = Durumsuz Widget, StatefulWidget = Durumlu Widget anlamlarına gelirler.

*StatefulWidget maliyetli bir widget'tır. StatelessWidget'a göre ekstradan bir State sınıfı olmak zorundadır. Bu State sınıfı ile durumları kontrol ederiz.

*StatelessWidget yaşam evresi, build fonksiyonu çalışır ve biter. build fonksiyonu çizmek anlamına gelir. Bir widget var olurken build fonksiyonu çalışır ve ekrana çizilir. Bunu biz değil flutter kendi yapar.

*StatefulWidget hayat evresi;
1) createState = Durum oluşturur.
2) initState = Uygulama ilk açıldığında çalışmasını istediğimiz kodları yazdığımız method.
3) mounted = Widget'ın ekrana monte edilip edilmediği bilgisini sunar.
4) didChangeDependencies = Context'in var oluşunun ilk evresidir. Sadece 1 defa çalışan bir methoddur.
5) build = Ekranda herhangi bir değişiklik yapılırsa, bu fonksiyonla o değişikliği ekranda görebiliriz. Eğer telefonunuz destekliyorsa bu fonksiyonu saniyede 120 defa çağırabilirsiniz.
6) didUpdateWidget = Widget'ın güncellenip güncellenmediği bilgisini sunar.
7) setState = build fonksiyonunu tekrardan çalıştırmak için kullanılır. Böylece ekranda değişen bir şeyler olmuşsa, değişiklikler ekrana yansıtılacaktır.
8) deactivate = İlgili Widget kapandığı zaman bu fonksiyon ile gerekli durumlara müdahele edebiliriz.
9) dispose = İlgili widget tamamen öldüğü zamanki durumda gerçekleşecek durumları içerir.

NOT! StatefulWidget evreleri, StatelessWidget içinde geçerlidir. Arasındaki en önemli fark, StatefulWidget için bu evrelere müdahele edebiliyorken StatelessWidget için bu evrelere müdahale edemiyoruz.

UYARI! StatefulWidget çok maliyetli bir widgettır. Daha çok ram harcar. Hayat evreleri içinde zorunlu olarak kullanmamız gereken bir durum yoksa StatefulWidget değil StatelessWidget kullanmalıyız.

Stateless ve Statefull widgetler.

State = Durum Less= suz  'Durumsuz' demektir.


Stateless Bir widget Geri dondürür.
Stateful Bir Durum override eder.

State Anasayfa Anasayfa sınıfının Durularını tutar.
Anasayfanın Başına _ işareti koyulur. Pravite olduğu için.

*uygulamanın hayat dongüsü(Evreler)
-Doğma
-Yaşama
--Uyanıklık
--Uyuma
--Bitkisel hayat(Bildirim alabilir-Whatsapdan bildirim örneği verildi.)
-Ölme (Çoğu Zaman bidirim alamaz)

StatefulWidget için createState() override edilir.

Widget'in hayat döngüsü;
*Stateless temelde tek bir evreleri var o yüzden yeni bir sınıf oluşturmuyoruz.