• First compile the program with "make" command. Run the program through this command: LD_LIBRARY_PATH=./lib ./bin/a0. To clear the obj folder type "make clean". To clear obj, lib, and bin folder type "make cleaner"
• I learned how to organize C programs with headers and source files, use include guards, compile object files into a shared library, dynamically link them, and automate the build process with a Makefile. I learned that compilation turns source files into object files, while dynamic linking allows executables to load shared libraries at runtime instead of embedding all the code directly.
• Linking the shared library with main.o was a learning curve, especially understanding the correct syntax and order required by the linker. 
• Disclosure section:
"I completed this assignment primarily on my own. I used ChatGPT to clarify specific concepts, including the purpose of the -Llib -lutil linker flags, their order in the compile command, and the use of the #ifndef macro in header files. For example, ChatGPT explained the standard header guard pattern:

#ifndef UTIL_H
#define UTIL_H
int printSong (char song[]);
#endif

I also received explanations of how the linker processes object files and libraries left to right, which helped me understand why commands such as:

clang main.o -o myprogram -Llib -lutil

must place main.o before the library flags. No code was directly copied into my submission; I only used these examples to better understand the concepts and then applied them in my own work."