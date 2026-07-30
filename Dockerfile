FROM php:8.3.32-fpm-trixie

RUN docker-php-ext-enable sodium

RUN apt-get update && apt install -y \
	git \
	zip

RUN curl -sS https://getcomposer.org/installer \
    | php -- --install-dir=/usr/local/bin --filename=composer

ARG PHPMD_RULESET_FILE=rulesets.xml
ENV PHPMD_RULESET_FILE=${PHPMD_RULESET_FILE}

RUN composer global require phpmd/phpmd
