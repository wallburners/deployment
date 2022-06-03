FROM nginx:alpine
COPY int.certificate.crt /int.certificate.crt
COPY int.ca_bundle.crt /int.ca_bundle.crt
COPY int.private.key /int.private.key
RUN  cat /int.certificate.crt /int.ca_bundle.crt >/etc/nginx/int.wallburners.art.crt
RUN  cp /int.private.key /etc/nginx/int.wallburners.art.key
RUN  rm /int.certificate.crt /int.ca_bundle.crt /int.private.key
COPY nginx-default.conf /etc/nginx/templates/default.conf.template
RUN mkdir -p /var/www/html
COPY index.html /var/www/html/index.html
COPY awb-icons.woff /var/www/html/awb-icons.woff
COPY fa-*.woff2 /var/www/html/
