#include<stdio.h>
#include<stdlib.h>
#include<string.h>



void lexical_analysis( char[100] str){

    printf( " im into lexical analysis");
}

int main(){

    printf(" process...");
    char[100] str;
    fgets( str, sizeof(str), stdin);
    printf( "sentence revceived: %s",str);
    lexical_analysis( str);
    return 0;
    
}