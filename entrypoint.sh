#!/bin/bash

if [ ! -d "/elasticsearch-8.9.0/data" ]; then
  mkdir /elasticsearch-8.9.0/data
fi

if [ ! -d "/elasticsearch-8.9.0/config/analysis" ]; then
  mkdir /elasticsearch-8.9.0/config/analysis
fi

if [ ! "$(ls -A /elasticsearch-8.9.0/config)" ]; then
  cp -r /defaultfile/elasticsearch-8.9.0/config/* /elasticsearch-8.9.0/config
fi


touch /elasticsearch-8.9.0/config/analysis/userdic.txt
touch /elasticsearch-8.9.0/config/analysis/synonym.txt

cd /elasticsearch-8.9.0
/elasticsearch-8.9.0/bin/elasticsearch