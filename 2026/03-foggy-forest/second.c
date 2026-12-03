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

  for (int down = 0; down < map_size - 1; down++) {
    for (int across = 1; across + down < map_size; across++) {
      for (int x = 0; x + across + down < map_size; x++) {
        for (int y = 0; y + across + down < map_size; y++) {
          if (map[x + down + map_size * y] == '#' &&
              map[x + down + across + map_size * (y + down)] == '#' &&
              map[x + across + map_size * (y + down + across)] == '#' &&
              map[x + map_size * (y + across)] == '#') {
            squares++;
          }
        }
      }
    }
  }

  printf("%d squares\n", squares);
  return 0;
}
