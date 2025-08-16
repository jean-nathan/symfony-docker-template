FROM php:8.2-fpm
# ↑ Pego uma "caixa" com PHP 8.2 já instalado

RUN apt-get update && apt-get install -y \
    git curl libpng-dev libxml2-dev zip unzip
# ↑ Instalo ferramentas que preciso (como instalar programas no computador)

COPY --from=composer:latest /usr/bin/composer /usr/bin/composer
# ↑ Copio o Composer (gerenciador de pacotes do PHP) para dentro

WORKDIR /var/www
# ↑ Defino que a pasta de trabalho é /var/www

RUN chown -R www-data:www-data /var/www
# ↑ Dou as permissões corretas para o servidor web

EXPOSE 9000
# ↑ Digo que a porta 9000 estará disponível

CMD ["php-fpm"]
# ↑ Comando que roda quando o container iniciar
