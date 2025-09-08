#!/usr/bin/env bash
set -e
./gradlew clean test jar
echo "Tests passed, jar built at build/libs/"
ls -l build/libs/
