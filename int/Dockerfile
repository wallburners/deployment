FROM nginx:alpine
COPY int.fullchain.pem /etc/nginx/int.wallburners.art.crt
COPY int.privkey.pem /etc/nginx/int.wallburners.art.key
RUN  rm /int.certificate.crt /int.ca_bundle.crt /int.private.key
COPY xfer.certificate.crt /xfer.certificate.crt
COPY xfer.ca_bundle.crt /xfer.ca_bundle.crt
COPY xfer.private.key /xfer.private.key
RUN  cat /xfer.certificate.crt /xfer.ca_bundle.crt >/etc/nginx/xfer.wallburners.art.crt
RUN  cp /xfer.private.key /etc/nginx/xfer.wallburners.art.key
RUN  rm /xfer.certificate.crt /xfer.ca_bundle.crt /xfer.private.key
COPY nginx-default.conf /etc/nginx/templates/default.conf.template
RUN mkdir -p /var/www/html
COPY index.html /var/www/html/index.html
COPY awb-icons.woff /var/www/html/awb-icons.woff
COPY fa-*.woff2 /var/www/html/
