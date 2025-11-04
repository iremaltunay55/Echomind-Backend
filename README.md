# Echomind API (TR)

## çalıştırma komutu
bundle exec rails s -b 127.0.0.1 -p 3000


Kapsamlı bir İngilizce öğrenme uygulaması için JSON tabanlı çekirdek API. JWT kimlik doğrulama, abonelik satın alma ve yönetimi, yapılandırılmış içerik (kurslar, dersler, egzersizler) ve öğrenen ilerleme takibini sağlar. Sadece API (core) katmanıdır.

## Gereksinimler

- Ruby 3.4 (bkz. `.ruby-version`)
- Rails 8.1
- PostgreSQL 13+
- Bundler

## Başlangıç

```bash
bundle install
bin/rails db:setup    # veritabanını oluşturur, migrate eder ve seed veriyi yükler
bin/rails server
```

Seed veriler ile iki hesap otomatik oluşur:

| E-posta | Şifre | Rol |
| --- | --- | --- |
| `admin@echomind.app` | `Password!23` | admin |
| `learner@echomind.app` | `Password!23` | student |

Ayrıca başlangıç paketleri, kurslar, dersler ve egzersizler oluşturulur; API’yi hemen deneyebilirsiniz.

## Ortam / Yapılandırma

JWT imzalama anahtarı varsayılan olarak `Rails.application.credentials.jwt_secret` (varsa), yoksa `secret_key_base` kullanır. Özel bir secret tanımlamak için:

```bash
bin/rails credentials:edit
# ekleyin: jwt_secret: cok-uzun-bir-secret
```

Geliştirme ortamında CORS açık gelir (`config/initializers/cors.rb`), böylece frontend uygulamaları rahatça istek atabilir.

## Kimlik Doğrulama Akışı

1. Kayıt — `POST /api/v1/auth/register`
   ```json
   {
     "user": {
       "email": "learner@example.com",
       "password": "Password!23",
       "password_confirmation": "Password!23"
     }
   }
   ```
2. Giriş — `POST /api/v1/auth/login`
3. Sonraki korumalı isteklerde başlık ekleyin: `Authorization: Bearer <token>`

Tüm korumalı controller’lar `Api::V1::BaseController` üzerinden JWT doğrulaması yapar. Admin işlemleri `authorize_admin!` ile korunur.

## Ana Uç Noktalar

Kullanıcı ve abonelik (öğrenci):

| Yöntem | Yol | Açıklama |
| --- | --- | --- |
| `POST` | `/api/v1/auth/register` | Yeni kullanıcı kaydı |
| `POST` | `/api/v1/auth/login` | JWT üretir |
| `GET`/`PATCH` | `/api/v1/profile` | Oturum sahibi profilini görüntüle/güncelle |
| `GET` | `/api/v1/packages` | Aktif paketleri listele |
| `GET` | `/api/v1/packages/:id` | Paket detayı (slug veya ID) |
| `GET` | `/api/v1/packages/:package_id/features` | Paket özellikleri |
| `GET` | `/api/v1/subscriptions` | Kullanıcının abonelikleri |
| `GET` | `/api/v1/subscriptions/:id` | Abonelik detayı |
| `POST` | `/api/v1/subscriptions` | Abonelik satın al |
| `PATCH` | `/api/v1/subscriptions/:id` | `auto_renew` veya iptal talebi |

İçerik ve ilerleme:

| Yöntem | Yol | Açıklama |
| --- | --- | --- |
| `GET` | `/api/v1/courses` | Kurslar |
| `GET` | `/api/v1/courses/:id` | Kurs detayı |
| `GET` | `/api/v1/courses/:course_id/lessons` | Kursun dersleri |
| `GET` | `/api/v1/lessons/:lesson_id/exercises` | Ders egzersizleri |
| `GET`/`PATCH` | `/api/v1/lessons/:lesson_id/progress` | Ders ilerlemesi |
| `GET` | `/api/v1/exercise_submissions` | Gönderilen egzersizler |
| `GET` | `/api/v1/exercise_submissions/:id` | Egzersiz gönderimi detayı |
| `POST` | `/api/v1/exercise_submissions` | Egzersiz gönderimi yap |
| `GET` | `/api/v1/lessons/:lesson_id/sentences` | Dersteki cümleleri listele |
| `GET` | `/api/v1/lessons/:lesson_id/sentences/:id` | Cümle detayı |

Admin (paket yönetimi):

| Yöntem | Yol | Açıklama |
| --- | --- | --- |
| `GET` | `/api/v1/admin/packages` | Tüm paketler |
| `GET` | `/api/v1/admin/packages/:id` | Paket detayı |
| `POST` | `/api/v1/admin/packages` | Paket oluştur |
| `PUT/PATCH` | `/api/v1/admin/packages/:id` | Paket güncelle |
| `DELETE` | `/api/v1/admin/packages/:id` | Paket sil |

Admin (cümle yönetimi):

| Yöntem | Yol | Açıklama |
| --- | --- | --- |
| `GET` | `/api/v1/admin/lessons/:lesson_id/sentences` | Cümleleri listele |
| `GET` | `/api/v1/admin/lessons/:lesson_id/sentences/:id` | Cümle detayı |
| `POST` | `/api/v1/admin/lessons/:lesson_id/sentences` | Cümle oluştur |
| `PUT/PATCH` | `/api/v1/admin/lessons/:lesson_id/sentences/:id` | Cümleyi güncelle |
| `DELETE` | `/api/v1/admin/lessons/:lesson_id/sentences/:id` | Cümleyi sil |

Notlar:
- Admin uçları için `Authorization: Bearer <admin_token>` gereklidir.
- Silme, aboneliği olan paketlerde engellenir.

## Abonelik ve Erişim Mantığı

Kullanıcı bir paket satın aldığında (`POST /api/v1/subscriptions`), `SubscriptionActivationService` aboneliği aktifleştirir ve paket seviyesine uygun kurslara kullanıcıyı otomatik kaydeder. `mixed` seviyeli kurslar her zaman dahildir.

## Postman Koleksiyonu

`docs/postman/Echomind API.postman_collection.json` dosyasını Postman’e içe aktarın. Değişkenler:
- `baseUrl`: Örn. `http://localhost:3000`
- `token`: Giriş sonrası aldığınız JWT (sadece korumalı isteklerde kullanılır)

Koleksiyon, örnek istek gövdeleri ve gerekli başlıklarla hazır gelir.

## Geliştirme İpuçları

- API-only Rails yapılandırması; session/view middleware yoktur.
- Yeni migration ekledikten sonra `bin/rails db:migrate` çalıştırın; seed dosyası idempotent tutulmuştur.

İyi çalışmalar!
