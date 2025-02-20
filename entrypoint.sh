#!/bin/bash

if [ ! -d "/elasticsearch-8.9.0/data" ]; then
  mkdir /elasticsearch-8.9.0/data
fi

if [ ! "$(ls -A /elasticsearch-8.9.0/config)" ]; then
  cp -r /defaultfile/elasticsearch-8.9.0/config/* /elasticsearch-8.9.0/config
fi

cd /elasticsearch-8.9.0
/elasticsearch-8.9.0/bin/elasticsearch