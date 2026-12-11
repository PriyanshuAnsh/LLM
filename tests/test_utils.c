#include "utils.h"
#include <stdio.h>
#include <stdlib.h>

#define EXPECTED_ARGS 2
void usage(void) {
    printf("Usage: test_utils file_path \n");
    exit(EXIT_FAILURE);
}
int main(int argc, char *argv[]) {
    if (argc != EXPECTED_ARGS) {
        usage();
    }
    File_S* file = readFile(argv[1]);
    printf("%zu\n", file->length);
    freeFile(file);
    return EXIT_SUCCESS;
}