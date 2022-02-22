FROM nginx:alpine
COPY nginx-default.conf /etc/nginx/templates/default.conf.template
COPY int.wallburners.art.crt /etc/nginx/int.wallburners.art.crt
COPY int.wallburners.art.key /etc/nginx/int.wallburners.art.key
RUN mkdir -p /var/www/html
COPY index.html /var/www/html/index.html
COPY awb-icons.woff /var/www/html/awb-icons.woff
COPY fa-*.woff2 /var/www/html/
