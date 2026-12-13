# include <stdlib.h>
# include <stdio.h>
# include <ctype.h>

# define NUL '\0'

int main (int argc, char ** argv) {
    char *  line    = NULL;
    size_t  linecap = 0;
    ssize_t linelen;
    while ((linelen = getline (&line, &linecap, stdin)) > 0) {
        char *  output;
        if ((output = (char *) malloc (linelen * sizeof (char))) == NULL) {
            perror ("Malloc failed");
            exit (1);
        }
        int input;
        if (!sscanf (line, "%d", &input)) {
            printf ("Failed to parse input\n"),
            exit (1);
        }
        sprintf (output, "%X", input);
        for (char * ptr = output; * ptr; ptr ++) {
            if ('1'  ==  * ptr)  {* ptr = 'I';}
            if ('0'  ==  * ptr)  {* ptr = 'O';}
            if (isdigit (* ptr)) {* output = NUL;}
        }
        printf ("%s\n", output);
        free (output);
    }
    free (line);
    exit (0);
}
