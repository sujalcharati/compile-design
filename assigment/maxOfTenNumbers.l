%{
    #include<stdlib.h>
    #include<stdio.h>

    int arr[10];
    int counter = 0;

%}

%%

[0-9]+ {

    if( counter < 10){
        arr[counter++] = atoi(yytext);
    }

}

[ \t\n]+  ;

%% 

int main(){

    printf(" Enter 10 numbers\n");
    yylex();
   
    int max = arr[0];

    for( int i=0; i< 10; i++){
        if( arr[i]> max){
            max = arr[i];
        }
    }

    printf("The greatest number among 10 numbers is %d", max);
    return 0;

}