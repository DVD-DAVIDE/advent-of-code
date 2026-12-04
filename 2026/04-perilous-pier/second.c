#include <stddef.h>
#include <stdio.h>
#include <stdlib.h>

#define CHUNK_SIZE 1024

int find_shortest_repeating(char *str, int n) {
  int pattern_len = 1;
  while (pattern_len < n) {
    int good_pattern = 1;
    for (int i = 0; i < pattern_len; i++) {
      char c = str[i];
      for (int j = pattern_len + i; j < n; j += pattern_len) {
        if (str[j] != c && str[j] != '?') {
          if (c == '?') {
            c = str[j];
          } else {
            good_pattern = 0;
            break;
          }
        }
      }
      if (!good_pattern)
        break;
    }
    if (good_pattern)
      break;
    pattern_len++;
  }
  return pattern_len;
}

int find_least_instructions(char *code) {
  int len = 0;
  int known = 0;
  while (code[len] != '\0' && code[len] != '\n') {
    if (code[len] != '?')
      known++;
    len++;
  }
  code[len] = '\0';
  if (known == 0 || known == 1)
    return 1;
  return find_shortest_repeating(code, len);
}

int main(int argc, char *argv[]) {
  if (argc != 2) {
    printf("Usage: %s [INPUT]\n", argv[0]);
    exit(0);
  }

  int answer = 0;
  FILE *input = fopen(argv[1], "r");
  if (!input) {
    perror("fopen");
    exit(1);
  }

  int maxlen = CHUNK_SIZE;
  char *barcode = malloc(sizeof(char) * maxlen);
  if (barcode == NULL) {
    printf("Failed to allocate memory");
    exit(1);
  }
  int len = 0;
  char c;
  while ((c = fgetc(input)) != EOF) {
    if (c == '\n')
      continue;

    barcode[len] = c;
    len++;
    if (len >= maxlen) {
      barcode = realloc(barcode, sizeof(char) * (maxlen + CHUNK_SIZE));
      if (barcode == NULL) {
        printf("Failed to allocate memory");
        exit(1);
      }
      maxlen += CHUNK_SIZE;
    }
  }
  fclose(input);

  answer = find_least_instructions(barcode);

  printf("%d\n", answer);
  return 0;
}
