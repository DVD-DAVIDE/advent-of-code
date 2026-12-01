#include <errno.h>
#include <stddef.h>
#include <stdio.h>
#include <stdlib.h>

struct item {
  long id;
  int count;
};

struct list {
  struct item *items;
  size_t length;
  size_t max_length;
};

void list_expand(struct list *list, size_t amount) {
  size_t new_size = list->max_length + amount;
  struct item *items = realloc(list->items, new_size * sizeof(struct item));
  if (items == NULL) {
    exit(1);
  }
  list->items = items;
  list->max_length = new_size;
}

void list_rev_bsort(struct list *list) {
  if (list->length < 2)
    return;
  for (size_t i = 1; i < list->length; i++) {
    for (size_t j = 0; j < list->length - 1; j++) {
      if (list->items[j].count > list->items[j + 1].count) {
        struct item item = list->items[j];
        list->items[j] = list->items[j + 1];
        list->items[j + 1] = item;
      }
    }
  }
}

void new_item(struct list *list, int id, int count) {
  struct item item = {
      .id = id,
      .count = count,
  };
  if (list->length >= list->max_length)
    list_expand(list, 100);

  list->items[list->length++] = item;
}

void add_item(struct list *list, int id) {
  for (uint i = 0; i < list->length; i++) {
    if (list->items[i].id == id) {
      list->items[i].count++;
      return;
    }
  }
  new_item(list, id, 1);
}

int main(int argc, char *argv[]) {
  struct list list = {.items = malloc(sizeof(struct item) * 200),
                      .length = 0,
                      .max_length = 200};
  char buf[100], *endptr;
  FILE *input = fopen((argc == 2 ? argv[1] : "input.txt"), "r");
  while (fgets(buf, 100, input)) {
    errno = 0;
    long id = strtol(buf, &endptr, 10);
    if (errno != 0 || endptr == buf) {
      exit(1);
    }
    add_item(&list, id);
  }
  fclose(input);
  list_rev_bsort(&list);
  long id1 = list.items[0].id, id2 = list.items[1].id, id3 = list.items[2].id;
  printf("There are %zu distinct items.\n", list.length);
  printf("The three most frequent are: %ld, %ld, %ld\n", id1, id2, id3);
  printf("Their product id: %ld\n", id1 * id2 * id3);
}
