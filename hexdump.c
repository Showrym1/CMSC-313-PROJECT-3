#include <stdio.h>
#include <stdlib.h>

#define BYTES_PER_LINE 16

int main(int argc, char *argv[]) {
    FILE *fp;
    unsigned char buffer[BYTES_PER_LINE];
    size_t bytesRead;
    unsigned int address = 0;

    if (argc != 2) {
        fprintf(stderr, "Usage: %s <filename>\n", argv[0]);
        return 1;
    }

    fp = fopen(argv[1], "rb");

    if (fp == NULL) {
        perror("Error opening file");
        return 1;
    }

    while ((bytesRead = fread(buffer, 1, BYTES_PER_LINE, fp)) > 0) {
        printf("%08x ", address);

        for (size_t i = 0; i < BYTES_PER_LINE; i++) {
            if (i < bytesRead) {
                printf("%02x ", buffer[i]);
            } else {
                printf("   ");
            }
        }

        printf("|");

        for (size_t i = 0; i < bytesRead; i++) {
            if (buffer[i] >= 32 && buffer[i] <= 126) {
                printf("%c", buffer[i]);
            } else {
                printf(".");
            }
        }

        printf("|\n");

        address += BYTES_PER_LINE;
    }

    fclose(fp);
    return 0;
}
