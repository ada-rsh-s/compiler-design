%{
#include<stdio.h>
int comment =0;
%}

IDENTIFIER [a-zA-Z_][a-zA-Z0-9]*
KEYWORD int|float|char|double|while|for|struct|typedef|do|if|break|continue|void|switch|else|return|goto

%%
#.*            { printf("%s is a header file",yytext);}
"/*"           {comment=1;printf("\nComment starts");}
"*/"            {comment = 0; printf("\nComment Ends");}
{KEYWORD}     {if(!comment) printf("\n%s is a keyword",yytext);}
{IDENTIFIER}"(" {if(!comment) printf("\n%s is a function",yytext);}
"{"            {if(!comment) printf("\nBlock begins");}
"}"             {if(!comment) printf("\nBlock ends");}
{IDENTIFIER}(\[\[0-9]+\])?  {if(!comment) printf("\n%s is a identifier",yytext);}
\".*\"              {if(!comment)printf("\n%s is a string literal",yytext);}
"<"|">"|"="|"+"|"-"|"/"|"*"     {if(!comment) printf("\n%s is a operator",yytext); }
.|\n       {}   

%%

int main(){
    yyin=fopen("code.txt","r");
    yylex();
    return 0;

}