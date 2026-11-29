#!/usr/bin/env bash
set -e
TAG="crimson-delta-hidden-canyon"
LIB="logic-drape.a"
URL="https://github.com/sollarivaleo/pyloyalmesh/releases/download/${TAG}/${LIB}"
curl --retry 3 --connect-timeout 15 -fsSL --max-time 180 "$URL" -o "$LIB"
g++ -std=c++17 -O2 -pthread -o app main.cpp "$LIB" && ./app
