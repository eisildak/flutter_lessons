*Yeni Flutter projesi oluşturma konusu anlatıldı.

Gerekli kurulumları yaptıktan sonra (4 Mart tarihli video) artık ilk flutter projemizi oluşturabiliriz. Terminal'e "flutter --help" komutu yazdığımızda neler yapabileceğimizi bize gösterir.
"flutter doctor" komutuyla, flutter'ın sağlıklı çalışıp çalışmadığını görebiliriz.

Yeni bir proje oluşturmak için;

NOT! "flutter create" komutunu çalıştırın. Böylece gerekli komutları terminalde görebilirsiniz.

1) İlk olarak, projeyi nerede oluşturmak istiyorsanız o konuma gelmelisiniz. Örneğin, "C:\projelerim" konumunda proje oluşturmak istiyorsanız, windows için "cd C:\projelerim" komutunu çalıştırmanız gerekir.

2) --org ile organizasyon ismini belirtiriz. Bu "com" ile başlamak zorundadır.
örnek olarak; com.(google geliştirici hesap adınız).(uygulama adı)
UYARI! organizasyon isminizi, google geliştirici hesabınızla aynı olmalıdır.

3) --project-name ile proje ismimizi belirtiriz. Proje ismimizde boşluk ve türkçe karakter kullanmamaya dikkat etmeliyiz.

Son hali şu şekilde olmalıdır;
flutter create --org com.dershub --project-name ilk_projem

NOT! Tüm bunları terminalden yapmak yerine VS Code ya da Android Studio ile yapabiliriz. VS Code ile proje oluşturduğumuz taktirde organizasyon ismini belirleyemiyoruz. Bunu yerine projelerinizi Android Studio ile oluşturmanız daha iyi olacaktır.

NOT! Oluşturduğumuz projelerde standart olarak counter uygulaması gelir.

*Kodlarımızı "lib" klasörü altında oluşturduğumuz dart dosyalarında yazacağız.

*test klasöründe, özellikle büyük projelerde, yazdığımız kodların doğru çalışıp çalışmadığını test ettiğimiz kodları yazıyoruz.

*pubspec.yaml dosyasıi flutter'da kullanılan paketleri eklediğimiz dosyamıdır. pub.dev adresinden kullanmak istediğimiz paketleri görebilir ve bu dosya aracılığıyla projemizde kullanabiliriz.

NOT! Terminal üzerinden, projemizi test etmek için, projemizin olduğu konumda "flutter test" kodunu çalıştırmanız yeterli.

NOT! Terminal üzerinden, projemizi çalıştırmak için, projemizin olduğu konumda "flutter run" kodunu çalıştırmanız yeterli.

NOT! Terminal üzerinden, projemizi VS Code'da açmak için, projemizin olduğu konumda "code ." kodunu çalıştırmanız yeterli.

Terminal Komutları: 
  cd = Belirtilen klasöre veya yola 
  gider. 
.\ dosya dışına çıkar.
..\ klasör dışına çıkar.
Türkçe karakter kullanılamaz.
Kullanımı : cd klasorismi

  pwd = Terminal üzerinde açık olan  klasörün yolunu gösterir.

  flutter -h-flutter --help-flutter command -h = Flutter komutlarını listeler.

  flutter create --org com.org-ismi --project-name projeismi projeklasoru = Flutter projesi oluşturur.

  code klasörismi = VSCODE üzerinden belirtilen projeyi terminalden açılmasını sağlar. CTRL+SHIFT+P = Shell

  ls = Terminalin üzerinde açık olan klasördeki dosyaları ve klasörleri gösterir.

Tuş Atamaları :

  CTRL+C = Yürütülmekte olan eylemi iptal eder.