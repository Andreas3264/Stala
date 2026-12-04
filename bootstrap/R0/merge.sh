#!/bin/bash
# set the working directory to the directory containing this script
cd "$(dirname "$0")"
source ../../scripts/build.conf

set -e # stop on error

mkdir ../../"$TEMP_DIR"/R0
cp -R ../../compiler ../../"$TEMP_DIR"/R0/compiler
cp -R ../../stdlib ../../"$TEMP_DIR"/R0/stdlib

# Remove unused sources
rm "../../$TEMP_DIR/R0/stdlib/x86_32_asm.stala"
rm "../../$TEMP_DIR/R0/stdlib/interpreter_asm.stala"
rm "../../$TEMP_DIR/R0/compiler/configs/compiler_64_to_32.stala"
rm "../../$TEMP_DIR/R0/compiler/configs/compiler_x86_32.stala"
rm "../../$TEMP_DIR/R0/compiler/output/compiler_out_x86_32.stala"

# Remove lines include "source.stala"
find "../../$TEMP_DIR/R0" -type f -name '*.stala' -exec sed -i '' '/^include "/d' {} +

# merge all files to one .stala file
find "../../$TEMP_DIR/R0" -type f -name '*.stala' -exec sh -c '
    for file do
        printf "# FILE: "
        printf "%s" "$(basename "$file")"
        printf "\n\n"
        cat "$file"
        printf "\n\n"
    done
' sh {} + > "../../$TEMP_DIR/compiler_R0.stala"