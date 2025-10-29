%{
#include <stdio.h>
#include <stdlib.h>
%}

%token LETTER DIGIT

%%
start : LETTER rest { printf("Valid Identifier\n"); }
      ;

rest : LETTER rest
     | DIGIT rest
     | /* empty */
     ;
%%

int main() {
    printf("Enter an identifier:\n");
    yyparse();
    return 0;
}

int yyerror(char *s) {
    printf("Invalid Identifier\n");
    exit(1);  // Stop parsing
}

