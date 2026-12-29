# Ödev Kutusu

Ödev teslim platformunun kaynak paketi.

## Kaynak kodu çıkarma

Bu klasördeki `source.part01` ve `source.part02` dosyaları, XZ sıkıştırılmış kaynak arşivinin iki parçasıdır. Windows PowerShell'de bu klasörde şu komutu çalıştırın:

```powershell
.\restore-source.ps1
```

Arşiv `source.tar.xz` olarak birleştirilir ve aynı klasöre çıkarılır. Ardından `package.json` dosyasının bulunduğu proje klasöründe:

```powershell
npm install
npm run dev
```

## Dağıtım

Uygulama Vercel'de `odev-teslim` projesinde çalışır. Öğrenci dosyaları özel Vercel Blob deposunda saklanır.

Vercel ortam değişkenleri kod deposuna eklenmez:
- `BLOB_READ_WRITE_TOKEN`
- `TEACHER_PASSWORD_HASH`
- `SESSION_SECRET`

Güvenlik nedeniyle gizli anahtarlar GitHub deposuna dahil edilmemiştir.
