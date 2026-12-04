#!/bin/bash

cd "$(dirname "$0")"
source build.conf
cd ..

set -e # stop on error

./scripts/clean.sh

mkdir "$TEMP_DIR"

echo "compiling StalaJava"
find bootstrap/StalaJava/src -type f -name "*.java" -print0 | xargs -0 javac -d "$TEMP_DIR"/StalaJava/bin

FIRST="R0"

echo "creating R0"
./bootstrap/"$FIRST"/merge.sh

echo "compiling $FIRST with original Java compiler"
java -cp "$TEMP_DIR"/StalaJava/bin/ main/Main stala "$TEMP_DIR"/compiler_"$FIRST".stala -out "$TEMP_DIR"/compiler_"$FIRST"
create_executable_from_asm "$TEMP_DIR"/compiler_"$FIRST"

cp "$TEMP_DIR"/compiler_R0.asm "$TEMP_DIR"/bootstrap.asm