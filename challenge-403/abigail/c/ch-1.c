# include <stdlib.h>
# include <stdio.h>

# include <ctype.h>

char * words [] = {"zero", "one", "two", "thr",   "four",
                   "five", "six", "svn", "eight", "ie"};

int main (int argc, char ** argv) {
    char *  line    = NULL;
    size_t  linecap = 0;
    ssize_t linelen;
    int letters ['z' - 'a' + 1];
    while ((linelen = getline (&line, &linecap, stdin)) > 0) {
        for (char i = 'a'; i <= 'z'; i ++) {letters [i - 'a'] = 0;}
        char * ptr = line;
        while (isdigit (* ptr)) {
            char * ptr2 = words [* ptr - '0'];
            while (* ptr2) {letters [* ptr2 ++ - 'a'] ++;}
            ptr ++;
        }
        int odds = 0;
        for (char i = 'a'; i <= 'z'; i ++) {odds += letters [i - 'a'] % 2;}
        printf ("%d\n", odds);
    }
    free (line);
    exit (0);
}
