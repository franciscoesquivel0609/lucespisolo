#include <stdio.h>
#include <stdlib.h>

int main() {
    FILE *f;

    f = fopen("/home/bh7/lucespisolo/gpio17.txt", "w");
    if (f == NULL) {
        perror("Error abriendo gpio17.txt");
        return 1;
    }
    fprintf(f, "1");
    fclose(f);

    f = fopen("/home/bh7/lucespisolo/gpio27.txt", "w");
    if (f == NULL) {
        perror("Error abriendo gpio27.txt");
        return 1;
    }
    fprintf(f, "1");
    fclose(f);

    f = fopen("/home/bh7/lucespisolo/gpio22.txt", "w");
    if (f == NULL) {
        perror("Error abriendo gpio22.txt");
        return 1;
    }
    fprintf(f, "1");
    fclose(f);

    return 0;
}
