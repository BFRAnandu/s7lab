/*Lex program to convert the substring abc to ABC*/

%{
#include <stdio.h>
%}

%%
"abc" { printf("ABC\n"); }
%%

int yywrap() {
	return 1;
}

int main(void) {
	yylex();
	return 0;
}

