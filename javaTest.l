%{
int enteros = 0;
int flotantes = 0;
int notacionCientifica = 0;
int hexadecimales = 0;
%}

%%

[a-zA-Z_][a-zA-Z_0-9]* { words++; chars += yyleng; printf("Word: %s\n", yytext); }
\n          { chars++; lines++; }

%%

int main(int argc, char **argv) {
    yylex();
    printf("Lines: %d, Words: %d, Characters: %d\n", lines, words, chars);
    return 0;
}

int yywrap() {
    return 1;
}