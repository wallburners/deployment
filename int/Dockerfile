FROM nginx:alpine
COPY int.fullchain.pem /etc/nginx/int.wallburners.art.crt
COPY int.privkey.pem /etc/nginx/int.wallburners.art.key
COPY nginx-default.conf /etc/nginx/templates/default.conf.template
RUN mkdir -p /var/www/html
COPY index.html /var/www/html/index.html
COPY awb-icons.woff /var/www/html/awb-icons.woff
COPY fa-*.woff2 /var/www/html/
