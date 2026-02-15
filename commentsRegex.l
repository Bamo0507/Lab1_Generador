%{
int comentariosUnaLinea = 0;
int comentariosMultiLinea = 0;
%}

%%

\/\/.* { comentariosUnaLinea++; }
\/\*([^*]|\*+[^*/])*\*+\/ { comentariosMultiLinea++; }

%%

int main(int argc, char **argv) {
    yylex();
    printf("Comentarios de una línea: %d, Comentarios multi línea: %d\n", comentariosUnaLinea, comentariosMultiLinea);
    return 0;
}

int yywrap() {
    return 1;
}