# PHP 8.4.28 security release.
FROM ghcr.io/shanginn/spiral-docker-image-base:master@sha256:0613d880fba97bceee4466cdb2d64b5dd8ec74e3293f0bc5d8a4722c9b585f3a

RUN apk add --no-cache --upgrade 'libcrypto3>=3.5.9-r1' 'libssl3>=3.5.9-r1' 'zlib>=1.4-r0' 'libxml2>=2.13.9-r3'
RUN php -r 'if (PHP_VERSION !== "8.4.28") { throw new RuntimeException("PHP 8.4.28 is required"); }'

WORKDIR /app
VOLUME /app

COPY --chown=som:som composer.json composer.lock /app/

RUN set -xe && \
    composer install \
        --prefer-dist --no-scripts \
        --no-progress --no-interaction

RUN chown som:som /app /opt

COPY --chown=som:som . /app

USER som

ENTRYPOINT ["php", "src/bot.php"]
