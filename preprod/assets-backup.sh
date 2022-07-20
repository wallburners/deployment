#!/bin/bash
kubectl exec js-api-master-0 -- sh -c 'tar czf - /assets' >~/Downloads/assets-`date +%F`.tgz
