#!/usr/bin/env bash

# Exit on error and print each command as it runs.
set -ex

# Run the program with bin/ on the classpath and forward all arguments.
java -cp bin com.craftinginterpreters.lox.Lox "$@"

