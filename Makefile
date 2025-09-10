CC = clang
CFLAGS = -std=c99 -Wall -pedantic -fPIC -I./src
all: bin/a0
obj/util.o: src/util.c src/util.h
	$(CC) $(CFLAGS) -c src/util.c -o obj/util.o
obj/main.o: src/main.c src/util.h
	$(CC) $(CFLAGS) -c src/main.c -o obj/main.o
lib/libutil.so : obj/util.o
	$(CC) -shared -fPIC -o lib/libutil.so obj/util.o
bin/a0: obj/main.o lib/libutil.so
	$(CC) obj/main.o -o bin/a0 -Llib -lutil
clean:
	rm -f obj/*.o
cleaner:
	rm -f obj/*.o lib/*.so bin/a0 