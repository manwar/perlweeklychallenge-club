# include <stdlib.h>
# include <stdio.h>


int main (int argc, char ** argv) {
    char *  line    = NULL;
    size_t  linecap = 0;
    ssize_t linelen;
    while ((linelen = getline (&line, &linecap, stdin)) > 0) {
        int total   = 0;
        int cur_l   = 0;
        char prev   = ' ';
        char * ptr  = line;
        while (* ptr != '\n') {
            cur_l  = * ptr == prev ? cur_l + 1 : 1;
            total += cur_l;
            prev   = * ptr ++;
        }
        printf ("%d\n", total);
    }
    free (line);
    exit (0);
}
