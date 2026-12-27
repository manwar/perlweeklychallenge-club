# include <stdlib.h>
# include <stdio.h>

# define NUL '\0'

int main (int argc, char ** argv) {
    char *  line    = NULL;
    size_t  linecap = 0;
    ssize_t linelen;
    while ((linelen = getline (&line, &linecap, stdin)) > 0) {
        /*
         * Parse the input. Find the start of the second string.
         * Count the lengths.
         */
        char * ptr    = line;
        char * source = line;
        char * target = NULL;
        int ssize = 0;
        int tsize = 0;
        while (* ptr) {
            if (* ptr == ';') {
                if (target == NULL) {
                    target = ptr + 1;
                }
                * ptr ++ = NUL;
                continue;
            }
            if (* ptr == '\n') {
                * ptr ++ = NUL;
                continue;
            }
            if (target == NULL) {ssize ++;}
            else                {tsize ++;}

            ptr ++;
        }

        int r = ssize - tsize;
        if (r < -1 || r > 1) {
            printf ("false\n");
            continue;
        }

        if (r == 0) {
            int diff = 0;
            for (int i = 0; * (source + i); i ++) {
                if (* (source + i) != * (target + i)) {
                    diff ++;
                }
            }
            printf ("%s\n", diff == 1 ? "true" : "false");
            continue;
        }

        if (r < 0) {
            char * tmp = source;  int t = ssize;
            source     = target;  ssize = tsize;
            target     = tmp;     tsize = t;
        }

        int i, j;
        for (i = j = 0; i < ssize && j < tsize; i ++) {
            j += * (source + i) == * (target + j);
        }
        printf ("%s\n", j == tsize ? "true" : "false");

    }
    free (line);
    exit (0);
}
