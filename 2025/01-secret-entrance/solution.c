#include <errno.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/types.h>
int main() {
  char buf[100];
  char *endptr;
  FILE *input = fopen("input.txt", "r");
  long dial = 50, clicks;
  int incr = 0;
  uint solution = 0;
  while (fgets(buf, 100, input)) {
    errno = 0;
    clicks = strtol(buf + 1, &endptr, 10);
    if (errno == ERANGE) {
      perror("strtol");
      exit(EXIT_FAILURE);
    }
    if (endptr == buf + 1) {
      fprintf(stderr, "No digits were found\n");
      exit(EXIT_FAILURE);
    }
    if (*buf == 'L') {
      incr = -1;
    } else
      incr = 1;

    for (long i = 0; i < clicks; i++) {
      dial += incr;
      if (dial < 0) {
        dial += 100;
      } else if (dial >= 100) {
        dial -= 100;
      }
      if (dial == 0) {
        solution++;
      }
    }

    incr = 0;
  }
  printf("%d\n", solution);
  return 0;
}
