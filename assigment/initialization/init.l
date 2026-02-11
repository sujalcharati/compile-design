%{
    #include<stdio.h>

%}

%% 


(int)[ \t]+[a-zA-Z_][a-zA-Z0-9_]*[ \t]*=
(int|float|char)[ \t]+[a-zA-Z_][a-zA-Z0-9_]*[ \t]*=[ \t]*[a-zA-Z0-9_]+;  { printf(" THIS IS VALID INITIALIZATION %s\n",yytext); }

%%

int main(){

    printf("Enter the variable :");
    yylex();
    return 0;
}

int yywrap(){
    return 1;
}


