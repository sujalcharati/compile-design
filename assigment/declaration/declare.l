%{
    #include<stdio.h>

%}

%% 

(int|float|char)[ \t]+[a-zA-Z_][a-zA-Z0-9_]*;  { printf(" THIS IS VALID DECLARATION %s\n",yytext); }

%%

int main(){

    printf("Enter the variable :");
    yylex();
    return 0;
}

int yywrap(){
    return 1;
}


