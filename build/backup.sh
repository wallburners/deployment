#!/bin/bash
mkdir -p $HOME/prod-backup/assets
mkdir -p $HOME/prod-backup/wbr-html
mkdir -p $HOME/prod-backup/pnft-html
/usr/local/bin/kubectl config use-context kubernetes-admin@prod
/usr/local/bin/kubectl exec -i mysql-0 -n wallburners -- sh -c \
  'mysqldump -uroot -p$MARIADB_ROOT_PASSWORD --hex-blob --databases wallburners wordpress' \
  | gzip -c >$HOME/prod-backup/wb-db-`date +%F`.sql.gz
/usr/local/bin/kubectl exec -i mysql-0 -n personalnft -- sh -c \
  'mysqldump -uroot -p$MARIADB_ROOT_PASSWORD --hex-blob wordpress' \
  | gzip -c >$HOME/prod-backup/pnft-db-`date +%F`.sql.gz
$HOME/krsync -av wordpress-0@wallburners:/var/www/html/ $HOME/prod-backup/wbr-html
$HOME/krsync -av wordpress-0@personalnft:/var/www/html/ $HOME/prod-backup/pnft-html
$HOME/krsync -av js-api-master-0@wallburners:/assets/ $HOME/prod-backup/assets
