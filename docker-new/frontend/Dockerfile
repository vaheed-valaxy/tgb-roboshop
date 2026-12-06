FROM nginx:1.24.0-alpine3.17-slim

# Remove default Nginx configuration and static content
RUN rm -rf /usr/share/nginx/html/* && \
    rm -f /etc/nginx/conf.d/default.conf

# Create Nginx temporary directories
RUN mkdir -p /var/cache/nginx/client_temp && \
    mkdir -p /var/cache/nginx/proxy_temp && \
    mkdir -p /var/cache/nginx/fastcgi_temp && \
    mkdir -p /var/cache/nginx/uwsgi_temp && \
    mkdir -p /var/cache/nginx/scgi_temp && \
    chown -R 101:101 /var/cache/nginx

# Configure Nginx to use a non-root writable PID location
# Remove the unnecessary user directive
RUN sed -i 's#pid /var/run/nginx.pid;#pid /tmp/nginx.pid;#' /etc/nginx/nginx.conf && \
    sed -i '/^[[:space:]]*user[[:space:]]/d' /etc/nginx/nginx.conf

# Copy custom Nginx configuration
COPY roboshop.conf /etc/nginx/conf.d/roboshop.conf

# Ensure Nginx configuration is readable
RUN chmod 644 /etc/nginx/conf.d/*.conf

# Copy frontend static files
COPY --chown=root:root static/ /usr/share/nginx/html/

# Set appropriate static file permissions
RUN chmod -R u=rwX,go=rX /usr/share/nginx/html

# Run Nginx as non-root user nginx(UID 101, GID 101)
USER 101:101

EXPOSE 8080

CMD ["nginx", "-g", "daemon off;"]
