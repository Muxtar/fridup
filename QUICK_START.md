# 🚀 Hızlı Başlangıç Kılavuzu

## Docker Compose ile Çalıştırma

### 1. Projeyi Başlatma

```bash
# Proje dizinine gidin
cd /Users/muxtarbayramov/Desktop/chat_cursor

# Tüm servisleri başlatın
docker-compose up -d
```

Bu komut şunları yapacak:
- MongoDB, Redis, PostgreSQL veritabanlarını başlatacak
- Backend (Go) servisini build edip başlatacak
- Frontend (Next.js) servisini build edip başlatacak
- Nginx reverse proxy'yi başlatacak

### 2. Servisleri Kontrol Etme

```bash
# Tüm servislerin durumunu kontrol edin
docker-compose ps

# Logları görüntüleyin
docker-compose logs -f
```

### 3. Uygulamaya Erişim

Tarayıcınızda şu adresi açın:
- **http://localhost**

API endpoint'leri:
- **http://localhost/api/v1**

### 4. Yaygın Komutlar

```bash
# Servisleri durdur
docker-compose down

# Servisleri yeniden başlat
docker-compose restart

# Belirli bir servisin loglarını görüntüle
docker-compose logs -f backend
docker-compose logs -f frontend

# Servisleri yeniden build et
docker-compose build --no-cache
docker-compose up -d
```

### 5. Makefile Kullanımı (Opsiyonel)

```bash
# Servisleri başlat
make up

# Servisleri durdur
make down

# Logları görüntüle
make logs

# Yeniden build et
make rebuild

# Servis durumunu kontrol et
make status
```

## Sorun Giderme

### Port 80 zaten kullanılıyor

`docker-compose.yml` dosyasında nginx portunu değiştirin:
```yaml
ports:
  - "8080:80"  # 8080 portunu kullan
```

Sonra frontend environment değişkenini güncelleyin:
```yaml
environment:
  NEXT_PUBLIC_API_URL: http://localhost:8080/api/v1
```

### Build hatası

```bash
# Cache'i temizle ve yeniden build et
docker-compose build --no-cache
docker-compose up -d
```

### Veritabanı bağlantı hatası

Servislerin sağlık kontrollerini kontrol edin:
```bash
docker-compose ps
```

Tüm servislerin `healthy` durumunda olduğundan emin olun. Eğer değilse:
```bash
docker-compose logs mongodb
docker-compose logs postgres
docker-compose logs redis
```

## Veritabanı Erişimi

### MongoDB
- Host: `localhost`
- Port: `27017`
- Database: `chat_app`

### PostgreSQL
- Host: `localhost`
- Port: `5432`
- User: `postgres`
- Password: `.env` dosyasından
- Database: `chat_app`

### Redis
- Host: `localhost`
- Port: `6379`

## Environment Değişkenleri

`.env` dosyası oluşturun (opsiyonel):
```bash
cp .env.example .env
```

Varsayılan değerler docker-compose.yml içinde tanımlıdır.

## Production Kullanımı

Production için:
1. `.env` dosyasında güçlü şifreler kullanın
2. `JWT_SECRET` değerini değiştirin
3. Nginx SSL konfigürasyonu ekleyin
4. Resource limitleri ekleyin

## Durdurma ve Temizleme

```bash
# Servisleri durdur
docker-compose down

# Servisleri ve volume'ları sil (VERİLER SİLİNİR!)
docker-compose down -v
```


