%{
#include<stdio.h>
int pos=0,neg=0;
%}

%%
-[0-9]+ {neg++;}
[0-9]+ {pos++;}
"\n"   {return 0;}
%%

int main(){
    printf("Enter the numbers");
    yylex();
    printf("Positive: %d \n Negative: %d",pos,neg);
    return 0;
}