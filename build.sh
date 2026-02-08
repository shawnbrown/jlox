#!/usr/bin/env bash

# Exit on error and print each command as it runs.
set -ex

# Create output directory if it doesn't exist (needed for JDK 8 and earlier).
mkdir -p bin

# Compile Java source into class files in bin/ directory.
javac -d bin src/com/craftinginterpreters/lox/*.java

