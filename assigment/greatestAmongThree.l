%{
    #include<stdlib.h>
    #include<string.h>

    int a,b,c;
%}

%%

[0-9]+ {

    if( !a) a = atoi(yytext);
    else if(!b) b = atoi(yytext);
    else c= atoi(yytext);
}

[ \t\n]+  ;

%%

int main(){
    a = b = c = 0;
    printf("Enter three numbers\n");
    yylex();

    int val = ( a >=b && a >=c)? a: ( b>=a && b>=c)? b:c;
    printf(" The largest number is %d",val);
    return 0;
}