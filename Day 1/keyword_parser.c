//lexical analyzer using c language

//algorithm:
//1. read the input file
//2. tokenize the input file
//3. check if the token is a keyword 
//4. if it is a keyword, print the keyword
//5. if it is not a keyword, print the token

//input:
//1. a file containing a program in c language

#include <stdio.h>
#include <string.h>
#include <ctype.h>
#include <stdlib.h>

#define MAX_LINE_LEN 1024
#define KEYWORD_COUNT 32

// List of 32 standard C keywords
const char *keywords[KEYWORD_COUNT] = {
    "auto", "break", "case", "char", "const", "continue", "default", "do",
    "double", "else", "enum", "extern", "float", "for", "goto", "if",
    "int", "long", "register", "return", "short", "signed", "sizeof", "static",
    "struct", "switch", "typedef", "union", "unsigned", "void", "volatile", "while"
};

// Trim leading whitespace
char *ltrim(char *s) {
    while (isspace((unsigned char)*s)) s++;
    return s;
}

// Check if a word is a keyword
int is_keyword(const char *word) {
    for (int i = 0; i < KEYWORD_COUNT; i++) {
        if (strcmp(word, keywords[i]) == 0)
            return 1;
    }
    return 0;
}

int main() {
    FILE *file = fopen("input.c", "r");
    if (!file) {
        perror("Could not open input file");
        return 1;
    }

    char line[MAX_LINE_LEN];
    int in_multiline_comment = 0;
    int line_number = 1;

    while (fgets(line, sizeof(line), file)) {
        char *trimmed = ltrim(line);

        // Handle multi-line comment start
        if (in_multiline_comment) {
            if (strstr(trimmed, "*/")) {
                in_multiline_comment = 0;
            }
            line_number++;
            continue;
        }

        if (strncmp(trimmed, "/*", 2) == 0) {
            in_multiline_comment = 1;
            continue;
        }

        // Ignore single line comments
        if (strncmp(trimmed, "//", 2) == 0) {
            line_number++;
            continue;
        }

        // Ignore empty or whitespace-only lines
        if (*trimmed == '\0' || *trimmed == '\n') {
            line_number++;
            continue;
        }

        // Preprocessor line
        if (*trimmed == '#') {
            printf("Line %d: Found package/preprocessor directive: %s", line_number, trimmed);
            line_number++;
            continue;
        }

        // Tokenize and check for keywords
        char *token = strtok(trimmed, " \t\n(){}[];=+-*/<>,.&|^!~?:");

        while (token != NULL) {
            if (is_keyword(token)) {
                printf("Line %d: Found keyword -> %s\n", line_number, token);
            }
            token = strtok(NULL, " \t\n(){}[];=+-*/<>,.&|^!~?:");
        }

        line_number++;
    }

    fclose(file);
    return 0;
}
