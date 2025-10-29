/* Lexical analyzer using lex tool */
 
%{
    int count = 0;
%}

keyword        break|case|char|do|double|else|float|for|if|int|return|sizeof|struct|switch|void|while
number         [0-9]+
arithmetic_op  \+|-|\*|\/|%
relational_op  ==|!=|<=|>=|<|>
logical_op     &&|\|\||!
assignment_op  =|\+=|-=|\*=|\/=|%=
singlecomment  \/\/.*
multicomment   \/\\*(.|\n)*?\\*\/
string         \".*?\"
identifier     [a-zA-Z_][a-zA-Z0-9_]*
header         \#.*

%%

{singlecomment}    ;
{multicomment}     ;
{header}           ;
{string}           { printf("%s\t Literal\n", yytext); count++; }
{keyword}          { printf("%s\t Keyword\n", yytext); count++; }
{number}           { printf("%s\t Number\n", yytext); count++; }
{assignment_op}    { printf("%s\t Assignment-Operator\n", yytext); count++; }
{relational_op}    { printf("%s\t Relational-Operator\n", yytext); count++; }
{logical_op}       { printf("%s\t Logical-Operator\n", yytext); count++; }
{arithmetic_op}    { printf("%s\t Arithmetic-Operator\n", yytext); count++; }
{identifier}       { printf("%s\t Identifier\n", yytext); count++; }

%%

int main() {
    FILE *file;
    file = fopen("input.c", "r");
    if (!file) {
        printf("Couldn't open file\n");
        exit(0);
    }
    yyin = file;
    yylex();
    printf("Count: %d\n", count);
    return 0;
}

int yywrap() {
    return 1;
}

