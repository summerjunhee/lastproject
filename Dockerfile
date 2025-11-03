FROM python:3.11-slim

ENV DEBIAN_FRONTEND=noninteractive

# Apache + 필수 패키지 설치
RUN apt-get update && apt-get install -y \
    apache2 apache2-bin apache2-utils apache2-data apache2-dev \
    libxml2-dev \
    build-essential libpq-dev libjpeg-dev zlib1g-dev \
    default-libmysqlclient-dev curl pkg-config dos2unix \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Python 의존성 설치
COPY requirements.txt ./
RUN pip install --no-cache-dir --upgrade pip && pip install --no-cache-dir -r requirements.txt

# 프로젝트 복사
COPY . .

# Apache 설정 파일 적용
COPY httpd-runserver.conf /etc/apache2/sites-available/000-default.conf

# start.sh 복사 및 권한 설정
COPY start.sh /start.sh

# **프록시 모듈 활성화**
RUN dos2unix /start.sh && chmod +x /start.sh
RUN a2enmod proxy && a2enmod proxy_http

EXPOSE 80
CMD ["/start.sh"]

