%{
int literales = 0;
%}

%%

\"(\\[nt\"\\]|[^\"\\])*\" { literales++; }

%%

int main(int argc, char **argv) {
    yylex();
    printf("Literales: %d\n", literales);
    return 0;
}

int yywrap() {
    return 1;
}