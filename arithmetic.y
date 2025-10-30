%{
#include<stdio.h>
int valid=1;
%}

%token id num op

%%
start:id '=' s ';'

s:id x
  | num x
  | '(' s ')'
  ;

  
x:op s
  |
  ;
%%

int main(){
    yyparse();
    if(valid){
        printf("\nEntered string is valid\n");
    }

}

void yyerror(){
printf("\nEntered string is invalid\n");
valid=0;
}