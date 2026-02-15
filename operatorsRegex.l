%{
int aritmeticos = 0;
int relacionales = 0;
int logicos = 0;
%}

%%

[+\-*/%] { aritmeticos++; }
(==|!=|<=|>=|<|>) { relacionales++; }
(&&|\|\||!) { logicos++; }

%%

int main(int argc, char **argv) {
    yylex();
    printf("Aritmeticos: %d, Relacionales: %d, Logicos: %d\n", aritmeticos, relacionales, logicos);
    return 0;
}

int yywrap() {
    return 1;
}