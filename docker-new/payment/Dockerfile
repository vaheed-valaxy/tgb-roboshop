# Stage: 1 - BUILD
FROM python:3.9.25-alpine3.22 AS builder
WORKDIR /app
COPY requirements.txt .
# COPY payment.ini .
# COPY *.py .
RUN apk add --no-cache --virtual .build-deps gcc musl-dev linux-headers python3-dev \
    && pip3 install --prefix=/install -r requirements.txt \
    && apk del .build-deps

# Stage: 2 - RUN
FROM python:3.9.25-alpine3.22
WORKDIR /app

# Create group with GID: 2222
# Create user with  UID: 1111
RUN addgroup -S -g 2222 roboshop && \
    adduser -S -u 1111 -G roboshop roboshop-payment
    
COPY --from=builder --chown=1111:2222 /install /usr/local
COPY --chown=1111:2222 payment.ini *.py requirements.txt .

# Ensure application files are readable by the non-root user
# RUN chmod -R u=rwX,g=rX,o=rX /app
RUN chmod -R 755 /app

USER 1111:2222
EXPOSE 8080
CMD ["uwsgi", "--ini", "payment.ini"]

# FROM python:3.9
# WORKDIR /app
# COPY requirements.txt .
# COPY payment.ini .
# COPY *.py .
# RUN pip3 install -r requirements.txt
# EXPOSE 8080
# CMD ["uwsgi", "--ini", "payment.ini"]
