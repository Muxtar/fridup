# Docker Compose Setup

Bu proje Docker Compose kullanarak tüm servisleri (Backend, Frontend, MongoDB, Redis, PostgreSQL, Nginx) çalıştırmak için hazırlanmıştır.

## Gereksinimler

- Docker
- Docker Compose

## Kurulum

1. Proje dizinine gidin:
```bash
cd /Users/muxtarbayramov/Desktop/chat_cursor
```

2. (Opsiyonel) Environment dosyası oluşturun:
```bash
cp .env.example .env
```

`.env` dosyasını düzenleyerek gerekli değişkenleri ayarlayın.

3. Docker Compose ile tüm servisleri başlatın:
```bash
docker-compose up -d
```

## Servisler

- **Nginx**: Port 80 - Reverse proxy
- **Frontend**: Next.js uygulaması
- **Backend**: Go API servisi (Port 8080 internal)
- **MongoDB**: Port 27017
- **Redis**: Port 6379
- **PostgreSQL**: Port 5432

## Erişim

Uygulamaya şu adresten erişebilirsiniz:
- **Web**: http://localhost
- **API**: http://localhost/api/v1
- **WebSocket**: ws://localhost/ws

## Komutlar

### Tüm servisleri başlat
```bash
docker-compose up -d
```

### Servisleri durdur
```bash
docker-compose down
```

### Logları görüntüle
```bash
docker-compose logs -f
```

### Belirli bir servisin loglarını görüntüle
```bash
docker-compose logs -f backend
docker-compose logs -f frontend
docker-compose logs -f nginx
```

### Servisleri yeniden başlat
```bash
docker-compose restart
```

### Tüm servisleri ve volume'ları sil
```bash
docker-compose down -v
```

### Servisleri yeniden build et
```bash
docker-compose build --no-cache
docker-compose up -d
```

## Veritabanı Bağlantıları

### MongoDB
- Host: `mongodb` (container içinden) veya `localhost` (host'tan)
- Port: `27017`
- Database: `chat_app`

### Redis
- Host: `redis` (container içinden) veya `localhost` (host'tan)
- Port: `6379`

### PostgreSQL
- Host: `postgres` (container içinden) veya `localhost` (host'tan)
- Port: `5432`
- User: `postgres` (varsayılan)
- Password: `.env` dosyasından
- Database: `chat_app`

## Sorun Giderme

### Port zaten kullanılıyor
Eğer port 80 zaten kullanılıyorsa, `docker-compose.yml` dosyasındaki nginx portunu değiştirebilirsiniz:
```yaml
ports:
  - "8080:80"  # 8080 portunu kullan
```

### Veritabanı bağlantı hatası
Servislerin sağlık kontrollerini kontrol edin:
```bash
docker-compose ps
```

Tüm servislerin `healthy` durumunda olduğundan emin olun.

### Build hatası
Cache'i temizleyerek yeniden build edin:
```bash
docker-compose build --no-cache
```

### Logları kontrol et
```bash
docker-compose logs backend
docker-compose logs frontend
docker-compose logs mongodb
```

## Production Kullanımı

Production ortamı için:

1. `.env` dosyasında güçlü şifreler kullanın
2. `JWT_SECRET` değerini güvenli bir değerle değiştirin
3. Nginx SSL konfigürasyonu ekleyin
4. Volume'ları düzenli olarak yedekleyin
5. Resource limitleri ekleyin (`docker-compose.yml` dosyasına)

## Volume'lar

Veriler aşağıdaki volume'larda saklanır:
- `mongodb_data`: MongoDB verileri
- `redis_data`: Redis verileri
- `postgres_data`: PostgreSQL verileri
- `backend_uploads`: Yüklenen dosyalar

Volume'ları yedeklemek için:
```bash
docker run --rm -v chat_cursor_mongodb_data:/data -v $(pwd):/backup alpine tar czf /backup/mongodb_backup.tar.gz /data
```


