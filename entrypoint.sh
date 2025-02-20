#!/bin/bash


DIR="$( cd "$( dirname "$0" )" && pwd -P )"
cd $DIR


if [ ! "$(ls -A /elasticsearch-8.9.0/data)" ]; then
  mkdir /elasticsearch-8.9.0/data
fi

if [ ! "$(ls -A /elasticsearch-8.9.0/config)" ]; then
  cp -r /defaultfile/elasticsearch-8.9.0/config/* /elasticsearch-8.9.0/config
fi

/elasticsearch-8.9.0/bin/elasticsearch
