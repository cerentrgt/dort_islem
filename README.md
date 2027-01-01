# Minik Matematik 🐼🚀

<img src="assets/icon/icon.png" width="120" alt="Minik Matematik ikonu: roketteki panda">

Çocukların toplama, çıkarma, çarpma ve bölmeyi oynayarak çalışması için yapılmış bir Flutter uygulaması. Hesap açmak gerekmez ve sorular internetsiz üretilir.

<p>
  <img src="docs/menu.jpg" width="220" alt="Ana menü: seviye seçimi ve yıldızlı test düğmeleri">
  <img src="docs/test.jpg" width="220" alt="Çarpma testi: doğru şık yeşil, seçilen yanlış şık kırmızı">
  <img src="docs/carpim-tablosu.jpg" width="220" alt="7'lerin çarpım tablosu">
</p>

## Neler var?

- **Dört işlem testleri:** Her testte rastgele üretilen 10 farklı soru.
- **Quiz:** Dört işlemden karışık çoktan seçmeli ve doğru/yanlış testleri.
- **Üç seviye:** Kolay, Orta ve Zor.
- **Yıldız ve rekor:** Her test ve seviyenin en iyi skoru cihazda saklanır.
- **Çarpım tablosu:** 0'dan 10'a kadar, sevimli hayvan animasyonlarıyla.

### Seviyeler

| Seviye | Toplama ve çıkarma | Çarpma ve bölme |
|---|---|---|
| Kolay | 1-10 | 1-5 |
| Orta | 1-50 | 1-10 |
| Zor | 10-100 | 3-12 |

Çıkarma sonuçları eksiye düşmez, bölmeler her zaman kalansızdır.

### Yıldızlar

| Doğru sayısı | Yıldız |
|---|---|
| 10 | ⭐⭐⭐ |
| 8-9 | ⭐⭐ |
| 5-7 | ⭐ |

## Çalıştırma

[Flutter](https://docs.flutter.dev/get-started/install) kurulu olmalı. Proje Flutter 3.35 ile denendi.

```sh
git clone https://github.com/cerentrgt/dort_islem.git
cd dort_islem
flutter pub get
flutter run
```

Windows'ta klonlarken "Filename too long" hatası alırsanız:

```sh
git clone -c core.longpaths=true https://github.com/cerentrgt/dort_islem.git
```

Testler için:

```sh
flutter test
```

## Kod yapısı

| Dosya | Görevi |
|---|---|
| `lib/service/QuestionGenerator.dart` | Soruları üretir |
| `lib/service/Level.dart` | Seviyelerin sayı aralıkları |
| `lib/service/Records.dart` | Yıldız sınırları, rekorlar ve seçilen seviye |
| `lib/screens/QuizPage/` | Bütün testlerin ortak ekranı ve sonuç penceresi |
| `lib/screens/CarpimTablosuPage/` | Çarpım tablosu |

## Gizlilik

Uygulama kişisel bilgi istemez. Skorlar yalnızca cihazda tutulur.
