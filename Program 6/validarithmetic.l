%{
#include "y.tab.h"
extern int yylval;
%}

%%
[0-9]+         { yylval = atoi(yytext); return NUMBER; }
[a-zA-Z]+      { return ID; }
[+\-*/()]      { return yytext[0]; }
[ \t\n]        ;  // skip whitespace
%%

int yywrap() { return 1; }

