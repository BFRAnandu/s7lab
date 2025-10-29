%{
#include "y.tab.h"
extern int yylval;
%}

%%
[0-9]+        { yylval = atoi(yytext); return NUMBER; }
[+\-*/()=]    { return yytext[0]; }
[ \t\n]       ; // skip whitespace
.             { return yytext[0]; }
%%

int yywrap() { return 1; }

