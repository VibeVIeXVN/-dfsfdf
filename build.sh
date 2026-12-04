#!/usr/bin/env bash
# Build ra file mod .jar (cần JDK 21 và Gradle 8.x đã cài)
set -e
[ -f gradlew ] || gradle wrapper --gradle-version 8.14
chmod +x gradlew
./gradlew build
echo "Xong! File mod nằm ở build/libs/ (dùng file KHÔNG có -sources)."
