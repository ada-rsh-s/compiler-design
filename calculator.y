%{
#include <stdio.h>
#include <stdlib.h>
int valid = 1;
%}

%token NUMBER

%left '+' '-'
%left '*' '/' '%'
%left '(' ')'

%%

AE : E { printf("The result is: %d\n", $$); }
   ;

E  : E '+' E   { $$ = $1 + $3; }
   | E '-' E   { $$ = $1 - $3; }
   | E '*' E   { $$ = $1 * $3; }
   | E '/' E   { $$ = $1 / $3; }
   | E '%' E   { $$ = $1 % $3; }
   | '(' E ')' { $$ = $2; }
   | NUMBER    { $$ = $1; }
   ;

%%

int main() {
    printf("Enter an arithmetic expression:\n");
    yyparse();
    return 0;
}

void yyerror() {
    printf("The string is not valid\n");
    valid = 0;
}
