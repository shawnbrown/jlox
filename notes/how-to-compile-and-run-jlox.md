
# Compiling and running `jlox`

The following commands are intended to be run from the project's root directory.


## Compile

Compile Java source files into bytecode (`.class` files):

```bash
javac -d out src/com/craftinginterpreters/lox/*.java
```

* `javac`: The Java compiler.
* `-d out`: The `-d` option specified a destination directory.
  * Creates an `out/` directory if it doesn't already exist.
  * Places compiled `.class` files in the destination directory, recreating the
    same directory structure used in the source files.
* `src/com/craftinginterpreters/lox/*.java`: The Java source files--matched with shell "globbing" syntax.
  * The shell expands this to something like:
    ```bash
    src/com/craftinginterpreters/lox/Lox.java
	src/com/craftinginterpreters/lox/Scanner.java
	src/com/craftinginterpreters/lox/Token.java
	...
	```


## Run

Run the compiled program.

```bash
java -cp out com.craftinginterpreters.lox.Lox
```

* `java`: The Java Virtual Machine launcher.
* `-cp out`: The `-cp` option specifies a "classpath". So this tells the launcher to search for classes inside the `out/` directory.
* `com.craftinginterpreters.lox.Lox`: The fully qualified class name. This tells the launcher where to find our `main` function (the program entry point).

## Bash scripts

### build.sh

```bash
#!/usr/bin/env bash

# Exit on error and print each command as it runs.
set -ex

# Create output directory if it doesn't exist (needed for JDK 8 and earlier).
mkdir -p bin

# Compile Java source into class files in bin/ directory.
javac -d bin src/com/craftinginterpreters/lox/*.java
```

### run.sh

```bash
#!/usr/bin/env bash

# Exit on error and print each command as it runs.
set -ex

# Run the program with bin/ on the classpath and forward all arguments.
java -cp bin com.craftinginterpreters.lox.Lox "$@"
```
