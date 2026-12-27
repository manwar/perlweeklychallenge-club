#!/opt/homebrew/bin/gawk

BEGIN {
    FS = ""
}

{
    total = cur_l = 0
    prev  = " "
    for (i = 1; i <= NF; i ++) {
        cur_l  = $i == prev ? cur_l + 1 : 1
        total += cur_l
        prev   = $i
    }
    print total
}
