#include <stdio.h>
#include <stdlib.h>

struct waypoint {
  struct waypoint *next;
  char color;
};

struct command {
  char color;
  long amount;
};

int main() {
  long travelled = 0;
  char path[] = "roygbv";
  struct waypoint *head = NULL, *curr = NULL;
  for (int i = 0; path[i] != '\0'; i++) {
    struct waypoint *w = malloc(sizeof(struct waypoint));

    if (w == NULL) {
      return 1;
    }
    w->color = path[i];
    w->next = NULL;
    if (head == NULL) {
      head = w;
      curr = w;
    } else {
      curr->next = w;
      curr = w;
    }
  }
  curr->next = head;

  curr = head;
  char c;
  while ((c = getchar()) != EOF) {
    if (!(c == 'r' || c == 'o' || c == 'y' || c == 'g' || c == 'b' ||
          c == 'v')) {
      continue;
    }
    do {
      curr = curr->next;
      travelled++;
    } while (curr->color != c);
  }

  printf("Travelled %ld\n", travelled);

  while (curr != head) {
    struct waypoint *temp = curr;
    curr = curr->next;
    free(temp);
  }
  free(head);
}
