all: clean test

test:
	$(CC) test.c -std=c99 -Wall -Wextra -Werror -o test
	./test

clean:
	rm -f test

.PHONY: all test clean
