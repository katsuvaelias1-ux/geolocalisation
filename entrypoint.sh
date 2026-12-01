
#!/bin/sh
set -e

# Préparation des caches Laravel
php artisan package:discover --ansi
php artisan config:cache
php artisan route:cache
php artisan view:cache

# Démarrage d'Apache
exec apache2-foreground
