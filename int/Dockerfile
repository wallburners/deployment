FROM nginx:alpine
COPY nginx-default.conf /etc/nginx/templates/default.conf.template
RUN mkdir -p /var/www/html
COPY index.html /var/www/html/index.html
COPY awb-icons.woff /var/www/html/awb-icons.woff
COPY fa-*.woff2 /var/www/html/
RUN apk add certbot certbot-nginx
COPY etc-periodic-daily-cert /etc/periodic/daily/cert
