#!/opt/homebrew/bin/gawk

BEGIN {
    FS = ";"
}

{
    source = $1
    target = $2
    r = length (source) - length (target)

    #
    # If the lengths differ by more than 1, you can't change one to
    # to other by adding, deleting, or changing a single character.
    #
    if (r < -1 || r > 1) {
        print "false"
        next
    }

    split (source, schars, "")
    split (target, tchars, "")
    #
    # If both strings are the same length, count the number of
    # positions where the corresponding characters differ. If there
    # is exactly one position the characters can differ, we can change
    # one string to the other by modifying a single character.
    #
    if (r == 0) {
        diff = 0
        for (i in schars) {
            if (schars [i] != tchars [i]) {diff ++}
        }
        print diff == 1 ? "true" : "false"
        next
    }

    #
    # The the second string is the largest, swap them.
    #
    if (r < 0) {
        split (source, tchars, "")
        split (target, schars, "")
    }

    #
    # Find out whether we can skip a single character from the first
    # string to get the second string
    #
    diff = 0
    for (i = j = 0; i < length (schars) && j < length (tchars); i ++) {
        if (schars [i] == tchars [j]) {
            j ++
        }
    }

    print j == length (tchars) ? "true" : "false"
}
