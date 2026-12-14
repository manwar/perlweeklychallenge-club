# include <stdlib.h>
# include <stdio.h>

# include <ctype.h>

int main (int argc, char ** argv) {
    char *  line    = NULL;
    size_t  linecap = 0;
    ssize_t linelen;
    while ((linelen = getline (&line, &linecap, stdin)) > 0) {
        int total  = 0;
        int dir    = 1;
        char * ptr = line;
        while (isdigit (* ptr)) {total += (* ptr ++) * (dir *= -1);}
        printf ("%s\n", total ? "false" : "true");
    }
    free (line);
    exit (0);
}
