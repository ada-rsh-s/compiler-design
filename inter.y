%{
#include<stdio.h>
#include<stdlib.h>
char p='A';
%}

%token NUMBER
%union {char dval;}
%left '+' '-'
%left '*' '/'
%type <dval> S
%type <dval> E


%%
S:E {printf("X = %c",$$);}

E: NUMBER
   |E '+' E  {printf("%c = %c + %c",p,$1,$3); $$=p; p++;}
   |E '-' E  {printf("%c = %c - %c",p,$1,$3);$$=p; p++;}
   |E '*' E  {printf("%c = %c * %c",p,$1,$3); $$=p; p++;}
   |E '/' E  {printf("%c = %c / %c",p,$1,$3);$$=p; p++;}
%%
int main(){
yyparse();
printf("\n");
}

void yyerror(){
    exit(0);
}
