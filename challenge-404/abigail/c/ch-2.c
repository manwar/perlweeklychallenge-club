# include <stdlib.h>
# include <stdio.h>
# include <ctype.h>


int main (int argc, char ** argv) {
    char order ['z' - 'a' + 1] = "qwertyuiopasdfghjklzxcvbnm";
    char index ['z' - 'a' + 1];

    for (char i = 0; i <= 'z' - 'a'; i ++) {
        index [order [i] - 'a'] = i;
    }

    char *  line    = NULL;
    size_t  linecap = 0;
    ssize_t linelen;
    while ((linelen = getline (&line, &linecap, stdin)) > 0) {
        int distance = 0;
        char pindex  = 0;
        char * ptr   = line;
        while (islower (* ptr)) {
            char cindex  = index [* ptr ++ - 'a'];
            distance    += abs (cindex - pindex);
            pindex       = cindex;
        }
        printf ("%d\n", distance);
    }
    exit (0);
}
