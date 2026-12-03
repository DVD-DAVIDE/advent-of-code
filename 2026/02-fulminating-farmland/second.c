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
  long travelled = 0, commands = 0;
  char path[] = "roygbv";
  struct waypoint *head = NULL, *curr = NULL;
  struct command colors[] = {{.color = 'r'}, {.color = 'o'}, {.color = 'y'},
                             {.color = 'g'}, {.color = 'b'}, {.color = 'v'}};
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
    switch (c) {
    case 'r':
      colors[0].amount++;
      break;
    case 'o':
      colors[1].amount++;
      break;
    case 'y':
      colors[2].amount++;
      break;
    case 'g':
      colors[3].amount++;
      break;
    case 'b':
      colors[4].amount++;
      break;
    case 'v':
      colors[5].amount++;
      break;
    default:
      continue;
      break;
    }
    commands++;
  }

  char *new_prog = malloc(sizeof(char) * (commands + 1));
  char *s = new_prog;
  for (int i = 0; i < commands; i++) {
    for (int j = 6; j > 0; j--) {
      if (colors[j % 6].amount > 0) {
        new_prog[i] = colors[j % 6].color;
        colors[j % 6].amount--;
        break;
      }
    }
  }
  new_prog[commands] = '\0';

  if (commands == 0) {
    goto cleanup;
  }

  do {
    do {
      curr = curr->next;
      travelled++;
    } while (curr->color != *new_prog);
  } while (*(++new_prog) != 0);

  printf("Travelled %ld\n", travelled);

cleanup:
  while (curr != head) {
    struct waypoint *temp = curr;
    curr = curr->next;
    free(temp);
  }
  free(head);
  free(s);
}
