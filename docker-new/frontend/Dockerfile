FROM nginx:1.24.0-alpine3.17-slim

# Remove default Nginx configuration and static content
RUN rm -rf /usr/share/nginx/html/* && \
    rm -f /etc/nginx/conf.d/default.conf

# Prepare directories required by non-root Nginx
RUN mkdir -p \
    /var/cache/nginx/client_temp \
    /var/cache/nginx/proxy_temp \
    /var/cache/nginx/fastcgi_temp \
    /var/cache/nginx/uwsgi_temp \
    /var/cache/nginx/scgi_temp \
    /run && \
    chown -R 101:101 /var/cache/nginx /run && \
    find /var/cache/nginx /run -type d -exec chmod 755 {} \; && \
    find /var/cache/nginx /run -type f -exec chmod 644 {} \;

# Remove unnecessary user directive
RUN sed -i '/^[[:space:]]*user[[:space:]]/d' /etc/nginx/nginx.conf

# Copy custom Nginx configuration
COPY roboshop.conf /etc/nginx/conf.d/roboshop.conf

# Ensure configuration is readable
RUN chmod 644 /etc/nginx/conf.d/roboshop.conf

# Copy frontend static files
COPY --chown=root:root static/ /usr/share/nginx/html/

# Static files must be readable by non-root Nginx
RUN chmod -R u=rwX,go=rX /usr/share/nginx/html

# Run as non-root
USER 101:101

EXPOSE 8080

CMD ["nginx", "-g", "daemon off;"]
