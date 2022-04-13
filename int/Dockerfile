FROM nginx:alpine
COPY certificate.crt /certificate.crt
COPY ca_bundle.crt /ca_bundle.crt
COPY private.key /private.key
RUN  cat /certificate.crt /ca_bundle.crt >/etc/nginx/int.wallburners.art.crt
RUN  cp /private.key /etc/nginx/int.wallburners.art.key
RUN  rm /certificate.crt /ca_bundle.crt /private.key
COPY nginx-default.conf /etc/nginx/templates/default.conf.template
RUN mkdir -p /var/www/html
COPY index.html /var/www/html/index.html
COPY awb-icons.woff /var/www/html/awb-icons.woff
COPY fa-*.woff2 /var/www/html/
