%{
#include <stdio.h>
%}
%%
^[0-9]+        { printf("line starts with digit\n"); }
[0-9]+         { printf("digit\n"); }
.              ;
%%

int yywrap() {
    return 1;  // prevents undefined reference error
}

int main() {
    printf("Enter the string: ");
    yylex();
    return 0;
}