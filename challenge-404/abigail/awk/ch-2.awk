#!/opt/homebrew/bin/gawk

BEGIN {
    split ("qwertyuiopasdfghjklzxcvbnm", order, "")
    for (i = 1; i <= length (order); i ++) {
        lindex [order [i]] = i - 1  # lindex maps character to its index
    }
    FS=""
}

{
    distance = 0
    pindex   = 0
    for (i = 1; i <= NF; i ++) {
        cindex    = lindex [$i]
                    # No abs() in AWK
        distance += cindex > pindex ? cindex - pindex : pindex - cindex
        pindex    = cindex
    }
    print distance
}
