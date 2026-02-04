%{
#include<stdio.h>
#include<stdlib.h>
%}

%%

[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}   { printf("Valid email: %s\n", yytext); }
[^ \t\n]+                                         { printf("Invalid email: %s\n", yytext); }
[ \t\n]                                           { /* skip whitespace */ }

%%

int main()
{
    printf("Enter email to validate:\n");
    yylex();
    return 0;
}

int yywrap()
{
    return 1;
}
