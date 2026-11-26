#include <stdio.h>
#include <stdlib.h>
void print_e_free(char* s) {
    printf("Stringa vista da C: %s\n", s);
    free(s);
}