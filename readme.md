## 📱 App Screenshots

Explore the Tunify mobile application.

\<table> \<tr> \<td align="center"> \<b>🏠 Home\</b>\<br /> \<img src="screenshots/home_screen.webp" width="240"
                alt="Tunify Home Screen" /> \</td> \<td align="center"> \<b>🔎 Search\</b>\<br /> \<img
                src="screenshots/search_screen.webp" width="240" alt="Tunify Search Screen" /> \</td> \</tr> \<tr> \<td
            align="center"> \<b>🎤 Artist Details\</b>\<br /> \<img src="screenshots/artist_screen.webp" width="240"
                alt="Artist Details" /> \</td> \<td align="center"> \<b>▶️ Music Player\</b>\<br /> \<img
                src="screenshots/player_screen.webp" width="240" alt="Music Player" /> \</td> \</tr> \<tr> \<td
            align="center"> \<b>❤️ Favorite Songs\</b>\<br /> \<img src="screenshots/favorite_songs.webp" width="240"
                alt="Favorite Songs" /> \</td> \<td align="center"> \<b>👤 User Profile\</b>\<br /> \<img
                src="screenshots/profile_screen.webp" width="240" alt="User Profile" /> \</td> \</tr> \</table>


## 1. Prerequisites

Before installing Tunify, make sure you have the following installed:

- PHP 8.4
- Composer
- MySQL
- **Redis Server**
- PHP Redis extension (`phpredis`) or Predis
- Node.js and NPM (if required)
- Flutter SDK
- Git

## 2. Install Redis

### Ubuntu / Debian

```bash
sudo apt update
sudo apt install redis-server
```

Enable and start Redis:

```bash
sudo systemctl enable redis-server
sudo systemctl start redis-server
```

Check Redis status:

```bash
sudo systemctl status redis-server
```

Test the Redis connection:

```bash
redis-cli ping
```

Expected response:

```text
PONG
```

### Windows

You can install Redis using Docker:

```bash
docker run -d \
--name tunify-redis \
-p 6379:6379 \
redis:alpine
```

Test the connection:

```bash
docker exec -it tunify-redis redis-cli ping
```

## 3. Install PHP Redis Extension

For Ubuntu / Debian:

```bash
sudo apt install php-redis
```

Verify installation:

```bash
php -m | grep redis
```

Alternatively, you can use Predis:

```bash
composer require predis/predis
```

## 4. Configure Redis in Laravel

Update your Laravel `.env` file:

```env
REDIS_CLIENT=phpredis
REDIS_HOST=127.0.0.1
REDIS_PASSWORD=null
REDIS_PORT=6379
```

Configure Redis for caching and queues if required:

```env
CACHE_STORE=redis
QUEUE_CONNECTION=redis
SESSION_DRIVER=redis
```

*For older Laravel versions, the cache setting may be `CACHE_DRIVER` instead of `CACHE_STORE`.*

## 5. Clear Laravel Configuration Cache

```bash
php artisan config:clear
php artisan cache:clear
```

## 6. Verify Redis Connection

```bash
php artisan tinker
```

Inside Tinker:

```php
Redis::ping();
```

Expected response:

```text
"PONG"
```

## 7. Start Laravel Backend

```bash
php artisan serve
```

If Tunify uses Redis queues, start a queue worker in another terminal:

```bash
php artisan queue:work redis
```

Your Laravel backend is now configured to use Redis.