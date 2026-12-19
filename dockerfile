# ============================================================
# Dockerfile : fabrique l'image du SITE (conteneur "app")
# Cette image n'existe pas toute prête sur Docker Hub,
# donc on la fabrique ici.
# ============================================================

# Point de départ : une image de Docker Hub qui contient déjà
# Linux + Apache (serveur web) + PHP 8.2.
FROM php:8.2-apache

# AJOUT 1 : installe l'extension mysqli dans PHP.
# Sans elle, PHP ne peut pas parler à MySQL
# (le "new mysqli(...)" de db.php planterait).
RUN docker-php-ext-install mysqli

# AJOUT 2 : copie ton projet (index.php, db.php, ...) dans
# le dossier où Apache cherche les pages du site.
#   "."               = le dossier de ton projet sur ton PC
#   "/var/www/html/"  = le dossier du site dans l'image
COPY . /var/www/html/