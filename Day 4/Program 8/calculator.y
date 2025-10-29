%{
#include <stdio.h>
%}

%token NUMBER

%left '+' '-'
%left '*' '/'

%%
stmt : expr { printf("Result = %d\n", $$); return 0; };

expr : expr '+' expr { $$ = $1 + $3; }
     | expr '-' expr { $$ = $1 - $3; }
     | expr '*' expr { $$ = $1 * $3; }
     | expr '/' expr { $$ = $1 / $3; }
     | '(' expr ')'  { $$ = $2; }
     | NUMBER        { $$ = $1; }
     ;
%%

int main() {
    printf("Enter the expression\n");
    yyparse();
    return 0;
}

int yyerror(char *s) {
    printf("Expression is invalid\n");
    return 0;
}

