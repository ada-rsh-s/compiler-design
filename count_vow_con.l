%{
#include<stdio.h>
int vow=0,con=0;
%}

%%
[a-zA-Z] { 
    if(strchr("AEIOUaeiou", yytext[0])) 
        vow++; 
    else 
        con++; 
}
"\n"   {return 0;}
%%

int main(){
    printf("Enter the string\n");
    yylex();
    printf("Consonants: %d \n Vowels: %d",con,vow);
    return 0;
}