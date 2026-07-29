# Çiling Ağaç Construct 3 Prototipi

## Projeyi açma

- Klasör projesi için Construct 3'te `Open project folder` ile bu klasörü seçin.
- Tek dosya sürümü için `CilingAgac-Prototip.c3p` dosyasını açın.
- Başlangıç layout'u `Menu` olmalıdır.
- Eski `giris` layout'u korunmuştur fakat oyun akışında kullanılmaz.

## Kontroller

- Fare veya dokunmatik ekran:
  - İlk dokunuş çilingi kaldırır.
  - İkinci dokunuş çiling havadayken vuruş yapar.
- Klavye:
  - `Boşluk` veya `Enter` aynı işlemleri yapar.
  - `Escape` oyun ekranından ana menüye döner.

## Ses

- `sounds/sopa_vurma_sesi.webm` yalnızca küçük çiling ile ayaktaki hedef sopa gerçekten çarpıştığında bir kez çalar.
- Çilingi kaldırma ve havaya vurma düğmelerinde bu ses çalınmaz.

## Oyun akışı

1. Ana menü
2. Nasıl Oynanır bölümü
3. Üç atışlık oyun
4. Çilingi kaldırma
5. Alttaki zamanlama göstergesinde sarı işareti yeşil bölgeye denk getirme
6. Havada zamanlamalı vuruş
7. Uçuş ve mesafe hesabı
8. Her atış için puan
9. Toplam sonuç
10. Tekrar oynama veya ana menü

## Görsel değiştirme

Görseller `images` klasöründedir:

| Nesne | Dosya | Ölçü |
|---|---|---:|
| Arka plan | `protobackground-default-000.png` | 1920×1080 |
| Oyuncu – hazır | `protocharacter-hazir-000.png` | 360×460 |
| Oyuncu – çilingi kaldırma | `protocharacter-kaldir-000.png` | 360×460 |
| Oyuncu – ana vuruş | `protocharacter-vur-000.png` | 360×460 |
| Çiling | `protochiling-default-000.png` | 160×45 |
| Mətə/hedef | `prototarget-default-000.png` | 180×120 |
| Buton | `protobutton-default-000.png` | 520×150 |
| Panel | `protopanel-default-000.png` | 400×120 |
| Vuruş efekti | `protoimpact-default-000.png` | 200×200 |

Yeni PNG'leri aynı adlarla değiştirirseniz oyun koduna dokunmak gerekmez. Ölçüler değişebilir; ancak karakterin ayak noktası, sopanın tutma noktası ve çilingin merkezi mevcut dosyalarla aynı yerde kalmalıdır.

### Karakter çizim kılavuzu

- Üç karakter karesi de şeffaf zeminli `360×460` PNG olmalıdır.
- Karakterin iki ayağı bütün karelerde aynı taban çizgisine basmalıdır.
- Baş ve gövde mümkün olduğunca aynı bölgede kalmalı; esas değişiklik kollar ve gövde eğiminde olmalıdır.
- Görselin pivot noktası yatayda `%50`, dikeyde `%90` konumundadır.
- Uzun sopa üç karakter karesinin her birine çizilmelidir.
- Çocuğun eli her karede sopanın aynı sap ucunu kavramalıdır.
- Sopa ve kollar tek bir resimde bulunduğu için birbirinden kopmaz.
- Eski `protocharacter-default-000.png` dosyası artık oyun tarafından kullanılmaz.

## Proje yapısı

- `layouts/Menu.json`: Ana menü
- `layouts/NasilOynanir.json`: Kuralları ve zamanlama göstergesini açıklayan bölüm
- `layouts/Oyun.json`: Oyun sahnesi
- `eventSheets/MenuES.json`: Menü event sheet'i
- `eventSheets/OyunES.json`: Oyun event sheet'i
- `scripts/main.js`: Prototip oynanış kodu
- `tools/generate_prototype_assets.ps1`: Geçici görselleri yeniden üreten araç
- `tools/generate_character_frames.ps1`: Yalnızca üç karakter prototipini yeniden üreten araç

Oynanış kodu şimdilik JavaScript dosyasındadır. Event sheet'ler özellikle boş bırakılmıştır; Construct editöründe sonraki mekanikleri görsel event sistemiyle eklemek mümkündür.
