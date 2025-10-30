%{
#include<stdio.h>
int words=0,chars=0,lines=0;
%}

%%
[a-zA-Z0-9] {chars++;} 
"\n" {lines++; words++;}
" "  {words++;} 
%%

int main(){
    yyin=fopen("input.txt","r");
    yylex();
    printf("\nNumber of words %d \n Number of chars %d \n Number of lines %d",words,chars,lines);
    return 0;
}