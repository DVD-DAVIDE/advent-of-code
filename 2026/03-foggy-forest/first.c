#include <stdio.h>
#include <stdlib.h>
int main() {
  int squares = 0;
  int map_size = 0;
  char *map;
  char c;
  while ((c = getchar()) == '.' || c == '#') {
    map_size++;
  }
  rewind(stdin);
  map = malloc(sizeof(char) * map_size * map_size + 1);
  char *p = map;
  while ((c = getchar()) != EOF) {
    if (c == '\n')
      continue;
    *p++ = c;
  }
  *p = '\0';

  for (int side = 1; side < map_size; side++) {
    for (int x = 0; x + side < map_size; x++) {
      for (int y = 0; y + side < map_size; y++) {
        if (map[x + map_size * y] == '#' &&
            map[x + side + map_size * y] == '#' &&
            map[x + map_size * (y + side)] == '#' &&
            map[x + side + map_size * (y + side)] == '#') {
          squares++;
        }
      }
    }
  }

  printf("%d squares\n", squares);
  return 0;
}
