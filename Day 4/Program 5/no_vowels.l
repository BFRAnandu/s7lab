/*lex program to din the number of vowels and consonants*/

%{
#include <stdio.h>
int vowel = 0, consonant = 0;
%}

%%
[aAeEiIoOuU]   { vowel++; }
[a-zA-Z]       { consonant++; }
%%

int yywrap() { return 1; }

int main() {
    printf("Enter input: ");
    yylex();
    printf("Vowels: %d\n", vowel);
    printf("Consonants: %d\n", consonant);
    return 0;
}

