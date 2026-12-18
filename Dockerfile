FROM php:8.6.1-fpm-alpine3.25

# mbstring is no longer built into the official php 8.6 images
# oniguruma comes from the base image's alpine release; a pinned version would
# break the build once alpine drops it, and dependabot only updates the FROM line
# hadolint ignore=DL3018
RUN apk add --no-cache oniguruma && \
    apk add --no-cache --virtual .build-deps oniguruma-dev && \
    docker-php-ext-install mbstring mysqli && \
    docker-php-ext-enable mysqli && \
    apk del .build-deps
