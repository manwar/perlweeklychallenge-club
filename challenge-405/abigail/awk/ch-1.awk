#!/opt/homebrew/bin/gawk

BEGIN {
    FS = ";"
}

{
    left  = $1
    right = $2
    r = length (left) - length (right)

    #
    # If the lengths differ by more than 1, you can't change one to
    # to other by adding, deleting, or changing a single character.
    #
    if (r < -1 || r > 1) {
        print "false"
        next
    }

    split (left,  lchars, "")
    split (right, rchars, "")
    #
    # If both strings are the same length, count the number of
    # positions where the corresponding characters differ. If there
    # is exactly one position the characters can differ, we can change
    # one string to the other by modifying a single character.
    #
    if (r == 0) {
        diff = 0
        for (i in lchars) {
            if (lchars [i] != rchars [i]) {diff ++}
        }
        print diff == 1 ? "true" : "false"
        next
    }

    #
    # The the second string is the largest, swap them.
    #
    if (r < 0) {
        tmp   = left
        left  = right
        right = tmp
    }

    #
    # Find out whether we can skip a single character from the first
    # string to get the second string
    #
    diff = 0
    for (i = j = 0; i < length (lchars) && j < length (rchars); i ++) {
        if (lchars [i] == rchars [j]) {
            j ++
        }
    }

    print i == j && i + 1 == length (lchars) || i == j + 1 ? "true" : "false"
}
