%{
#include "y.tab.h"
%}

%%
[0-9]+  {yylval.dval=yytext[0]; return NUMBER;}
.       {return yytext[0];}
"\n"    {return 0;}

%%

