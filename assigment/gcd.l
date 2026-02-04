%{
  #include<stdio.h>
  #include<stdlib.h>

  int num1;
  int num2;

%}


%%

[0-9]+ {

    num1 = atoi(yytext);
    num2 = atoi(yytext);


}

%%

int main(){

    printf(" enter two numbers");
    yylex();

    int val = ( num1 > num2)? num1 :num2;

    int gcd =1;

    for( int i=1; i<= val; i++){

        if( val%i ==0){
            gcd = i;
        }
    }

    printf(" the gcd of two number is %d",gcd);
    return 0;

}