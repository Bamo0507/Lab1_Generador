%{
int enteros = 0;
int flotantes = 0;
int notacionCientifica = 0;
int hexadecimales = 0;
%}

%%

0[xX][0-9a-fA-F]+ { hexadecimales++; }
[0-9]+[eE][+-]?[0-9]+ { notacionCientifica++; }
[0-9]+\.[0-9]+ { flotantes++; }
[0-9]+ { enteros++; }

%%

int main(int argc, char **argv) {
    yylex();
    printf("Enteros: %d, Flotantes: %d, Notación Científica: %d, Hexadecimales: %d\n", enteros, flotantes, notacionCientifica, hexadecimales);
    return 0;
}

int yywrap() {
    return 1;
}