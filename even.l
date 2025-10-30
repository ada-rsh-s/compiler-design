%{

%}

%s q0 q1 q2 q3

%%
<q0>0 BEGIN q1;
<q0>1 BEGIN q2;
<q0>\n {printf("ACCEPTED"); exit(0);}


<q1>1 BEGIN q3;
<q1>0 BEGIN q0;
<q1>\n {printf("NOT ACCEPTED");  exit(0);}

<q2>0 BEGIN q3;
<q2>1 BEGIN q0;
<q2>\n {printf("NOT ACCEPTED");  exit(0);}

<q3>1 BEGIN q1;
<q3>0 BEGIN q2;
<q3>\n {printf("NOT ACCEPTED");  exit(0);}
%%

int main(){
    printf("Enter the string");
    BEGIN q0;
    yylex();
    printf("\n");
    return 0;
}