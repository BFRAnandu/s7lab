#include <ctype.h>
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int n, m = 0, p, i = 0, j = 0;
char a[10][10], f[10];
void follow(char c);
void first(char c);

int main() {
    int choice;
    char c, ch;
    printf("Enter the no of productions: ");
    scanf("%d", &n);
    printf("Enter the %d productions:\n", n);
    for (i = 0; i < n; i++) {
        scanf("%s", a[i]);
    }

    do {
        m = 0;
        printf("Enter an element (to find first & follow): ");
        scanf(" %c", &c);

        first(c);
        printf("First(%c) = {", c);
        for (i = 0; i < m; i++) {
            printf("%c", f[i]);
            if (i < m - 1) printf(",");
        }
        printf("}\n");

        m = 0;
        follow(c);
        printf("Follow(%c) = {", c);
        for (i = 0; i < m; i++) {
            printf("%c", f[i]);
            if (i < m - 1) printf(",");
        }
        printf("}\n");

        printf("Continue(0/1)? ");
        scanf("%d", &choice);
    } while (choice == 1);

    return 0;
}

void first(char c) {
    int k;
    if (!(isupper(c))) {
        f[m++] = c;
        return;
    }

    for (k = 0; k < n; k++) {
        if (a[k][0] == c) {
            if (a[k][2] == '$') {
                follow(a[k][0]);
            } else if (islower(a[k][2])) {
                f[m++] = a[k][2];
            } else {
                first(a[k][2]);
            }
        }
    }
}

void follow(char c) {
    if (a[0][0] == c) {
        f[m++] = '$';
    }

    for (int i = 0; i < n; i++) {
        for (int j = 2; j < strlen(a[i]); j++) {
            if (a[i][j] == c) {
                if (a[i][j + 1] != '\0') {
                    first(a[i][j + 1]);
                }
                if (a[i][j + 1] == '\0' && c != a[i][0]) {
                    follow(a[i][0]);
                }
            }
        }
    }
}
