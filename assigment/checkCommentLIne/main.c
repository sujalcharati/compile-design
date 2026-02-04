#include<stdio.h>
#include<stdlib.h>

extern FILE *yyin, *yyout;
extern int singleline, multiline;
int yylex();

int main()
{
    yyin = fopen("normalfile.c", "r");
    yyout = fopen("output.c", "w");
    yylex();

    printf("Comments removed successfully.\n");
    printf(" the number of single line comments are: %d\n",singleline);
    printf(" the number of multi line comments are: %d\n",multiline);
    fclose(yyin);
    fclose(yyout);
    return 0;
}

int yywrap()
{
    return 1;
}
