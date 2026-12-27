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
        char * ptr   = line;
        char * left  = line;
        char * right = NULL;
        int lsize = 0;
        int rsize = 0;
        while (* ptr) {
            if (* ptr == ';') {
                if (right == NULL) {
                    right = ptr + 1;
                }
                * ptr ++ = NUL;
                continue;
            }
            if (* ptr == '\n') {
                * ptr ++ = NUL;
                continue;
            }
            if (right == NULL) {lsize ++;}
            else               {rsize ++;}

            ptr ++;
        }

        int r = lsize - rsize;
        if (r < -1 || r > 1) {
            printf ("false\n");
            continue;
        }

        if (r == 0) {
            int diff = 0;
            for (int i = 0; * (left + i); i ++) {
                if (* (left + i) != * (right + i)) {
                    diff ++;
                }
            }
            printf ("%s\n", diff == 1 ? "true" : "false");
            continue;
        }

        if (r < 0) {
            char * tmp = left;    int t = lsize;
            left       = right;   lsize = rsize;
            right      = tmp;     rsize = t;
        }

        int i, j;
        for (i = j = 0; i < lsize && j < rsize; i ++) {
            j += * (left + i) == * (right + j);
        }
        printf ("%s\n", j == rsize ? "true" : "false");

    }
    free (line);
    exit (0);
}
