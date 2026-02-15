%{
#include <stdio.h>
int keywords = 0;
int ciclos = 0;
int puntuacion = 0;
%}

%%


fun|val|var|if|else|when|return|class|object|interface|package|import|null|true|false {
    keywords++;
}

for|while|do|break|continue|in {
    ciclos++;
}


(\(|\)|\{|\}|\[|\]) {
    puntuacion++;
}

%%

int main(int argc, char **argv) {
    yylex();
    printf("keywords: %d, ciclos: %d, puntuacion: %d\n", keywords, ciclos, puntuacion);
    return 0;
}

int yywrap() {
    return 1;
}