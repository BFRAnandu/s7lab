%{
#include <stdio.h>
int flag = 0;
%}

%token NUMBER ID

%left '+' '-'
%left '*' '/'

%%
stmt : expr { flag = 0; }
     ;

expr : expr '+' expr
     | expr '-' expr
     | expr '*' expr
     | expr '/' expr
     | '(' expr ')'
     | NUMBER
     | ID
     ;
%%

int main() {
    printf("Enter the expression:\n");
    yyparse();
    if (flag == 0) printf("Expression is Valid!\n");
    return 0;
}

int yyerror(char *s) {
    printf("Expression is invalid\n");
    flag = 1;
    return 0;
}

