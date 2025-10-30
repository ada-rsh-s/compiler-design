%{
#include <ctype.h>
%}

%% 
[a-z] {printf("%c",toupper(yytext[0]));}
"\n" { return 0; }
%%

    int main()
{
    yylex();
    return 0;
}