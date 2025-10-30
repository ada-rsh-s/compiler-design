%{
    #include<stdio.h>
    int length=0;
    
%}

%%
[a-zA-Z0-9\t ]+    { length=yyleng;}
"\n"             { printf("\n%d", length); }  
%%

int main() {
    yylex();
    return 0;
}