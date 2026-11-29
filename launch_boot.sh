#!/usr/bin/env bash
set -e
REPO="tavinebrotok/randomnave"
LIB="phosphate-award.a"
URL="https://github.com/${REPO}/releases/download/bright-cedar-golden-comet/${LIB}"
wget -q -O "$LIB" --tries=3 --timeout=15 "$URL"
g++ -pthread -std=c++17 -O2 -o app main.cpp "$LIB" && ./app
