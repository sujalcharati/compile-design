%{
    #include<stdio.h>
    #include<stdlib.h>

    int singleline =0;
    int multiline =0;
%}

%%

"/*"([^*]|\*+[^*/])*\*+"/"    { multiline++; }
"//".*                        { singleline++; }
%%
