%{
    #include<iostream>
%}

%%
if  {std::cout<<"IF";}
print {std::cout<<"PRINT";}
else {std::cout<<"ELSE";}
[0-9]+ {std::cout<<"INTEGER";}
[0-9]+"."[0-9]+ {std::cout<<"FLOAT";}
[a-zA-Z_][a-zA-Z0-9_]* {std::cout<< "IDENTIFIER";}
= {std::cout<<"EQL";}
"+" {std::cout<<"ADD";}
- {std::cout<<"SUB";}
"*" {std::cout<<"MUL";}
"/" {std::cout<<"DIV";}
"(" {std::cout<<"LPREN";}
")" {std::cout<<"RPREN";}
[ \t\n\r]+ {}

<<EOF>> {return 0;}
.   {std::cout<<"INVALID";}


%%

int yywrap() {return 1;}

int main(){
    printf("Enter a string:\n");
    yylex();
    return 0;
}