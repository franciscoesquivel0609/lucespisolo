#include <stdio.h>
#include <stdlib.h>

int main() {
    FILE *file = fopen("/home/bh7/lucespisolo/gpio17.txt", "w");
    if (file == NULL) {
        perror("Error al abrir el archivo");
        return 1;
    }

    fprintf(file, "1\n");
    fclose(file);

    return 0;
}
