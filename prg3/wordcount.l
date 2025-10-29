/*lex program to display the no of lines words and characters*/

%{
#include <stdio.h>
int line = 0, word = 0, ch = 0;
%}

%%
[a-zA-Z0-9]+       { ch += yyleng; word++; }
[ \t]+             { ch += yyleng; }
\n                 { ch++; line++; word++; }
%%

int main(int argc, char *argv[]) {
    if (argc > 1) {
        FILE *file = fopen(argv[1], "r");
        if (!file) {
            perror("File open failed");
            return 1;
        }
        yyin = file;
    }

    yylex();

    printf("Lines: %d\n", line);
    printf("Words: %d\n", word);
    printf("Characters: %d\n", ch);

    return 0;
}

int yywrap(void) {
    return 1;
}

