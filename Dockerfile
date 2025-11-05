FROM alpine

RUN apk add nginx && \
    adduser -D -g 'user1' user1 && \
    mkdir -p /www/html /var/lib/nginx/logs /var/lib/nginx/tmp /run/nginx && \
    chown -R user1:user1 /var/lib/nginx /var/log/nginx /run/nginx /www && \
    chmod -R 755 /var/lib/nginx /var/log/nginx /run/nginx /www

COPY nginx.conf /etc/nginx/nginx.conf

COPY index.html /www/html/index.html

VOLUME /user1/html

USER user1

EXPOSE 8080

CMD ["nginx", "-g", "daemon off;"]
