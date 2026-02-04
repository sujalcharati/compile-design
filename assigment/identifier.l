%{
#include <stdio.h>
%}

%%
[_a-zA-Z][_a-zA-Z0-9]*   {
                            printf("The identifier is %s\n", yytext);
                        }
%%
int main()
{
    printf("Enter the input: ");
    yylex();
    return 1;
}
int yywrap(){
return 1;
}