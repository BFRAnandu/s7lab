%{
#include "y.tab.h"
%}

%%
[a-zA-Z]       { return LETTER; }
[0-9]          { return DIGIT; }
[ \t\n]        ;  // ignore whitespace
.              { return yytext[0]; }  // pass unknown characters
%%

int yywrap() { return 1; }

