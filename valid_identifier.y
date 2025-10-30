%{
#include<stdio.h>
int valid =1;
%}

%token letter digit

%%
start:letter s
      ;

s: letter s |digit s
    |
    ;
%%

int main(){
    yyparse();
    if(valid){
        printf("\n The entered identifier is valid");

    }
    
    return 0;
}


void yyerror(){
    printf("\nInvalid Identifier");
    valid=0;

}