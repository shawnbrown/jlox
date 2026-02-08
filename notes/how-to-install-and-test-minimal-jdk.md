
# Installing minimal Java development tools on Fedora 42.


## Terms

**JVM (Java Virtual Machine):** The engine that executes Java bytecode.

**JRE (Java Runtime Environment):** The JVM plus libraries required to run Java applications.

**JDK (Java Development Kit):** The JRE plus tools required to develop and compile Java applications.


## Determine which version of Java is standard for the system.

Verify which version of Java is provided by default:

```bash
dnf repoquery --installed | grep openjdk
```

On the system, we see that the "java-21-openjdk-headless" is installed. This is a runtime-only subset of OpenJDK which implements the JRE (Java Runtime Environment). Since the system is using the Java 21 JRE, we will install the Java 21 JDK.


## Install minimal JDK package for the system's default Java version.

Run the following at the command line:

```bash
sudo dnf install java-21-openjdk-devel
```

This package should add `javac`, headers, and tools without installing unneeded GUI features.


# Test installation with a Hello World example.


### Source Code

```java
// Hello.java

public class Hello {
    public static void main(String[] args) {
        System.out.println("Hello, world!");
    }
}
```


#### Understanding the *Program Entry Point* Method Declaration

```java
    public static void main(String[] args) { ... }
```

* Modifiers and return type: **`public static void`**
  * `public`: An access modifier that allows the JVM to execute the method from outside the class.
  * `static`: Allows the method to run without creating an instance of the class.
  * `void`: The return type "void" means this method does not return a value.
* Method signature: **`main(String[] args)`**
  * `main`: The specific name the JVM looks for to start the program.
  * `String[] args`: The method's parameters--a list of text arguments passed from the command line.
* Method body: **`{ ... }`**


### Compile

```bash
javac Hello.java
```


### Run

```bash
java Hello
```

