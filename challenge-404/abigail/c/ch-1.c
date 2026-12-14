# include <stdlib.h>
# include <stdio.h>


int main (int argc, char ** argv) {
    char *  line    = NULL;
    size_t  linecap = 0;
    ssize_t linelen;
    while ((linelen = getline (&line, &linecap, stdin)) > 0) {
        char * ptr = line;
        while (* ptr) {
            switch (* ptr) {
                case 'a':
                case 'e':
                case 'i':
                case 'o':
                case 'u': break;
                default : printf ("%c", * ptr);
            }
            ptr ++;
        }
    }
    exit (0);
}
