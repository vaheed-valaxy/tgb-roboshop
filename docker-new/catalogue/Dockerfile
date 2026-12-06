# Stage: 1 - BUILD
FROM node:20.20.2-alpine3.22 AS builder
WORKDIR /app
COPY package.json .
COPY *.js .
RUN npm install

# Stage: 2 - RUN
FROM node:20.20.2-alpine3.22
WORKDIR /app

# Create group with GID 2222
# Create user with UID 1111
RUN addgroup -S -g 2222 roboshop && \
    adduser -S -u 1111 -G roboshop roboshop-catalogue

# Copy application files with correct ownership
COPY --from=builder --chown=1111:2222 /app /app

# Ensure application files are readable by the non-root user
# RUN chmod -R u=rwX,g=rX,o=rX /app
RUN chmod -R 755 /app

USER 1111:2222
EXPOSE 8080
CMD ["node", "server.js"]
