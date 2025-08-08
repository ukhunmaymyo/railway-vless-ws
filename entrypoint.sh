#!/bin/sh
UUID=${UUID:-"bb5ee4d8-fa74-4b74-8a9c-c4737b5dbb21"}
sed -i "s/\"bb5ee4d8-fa74-4b74-8a9c-c4737b5dbb21\"/$UUID/" /etc/xray/config.json
xray -config /etc/xray/config.json
