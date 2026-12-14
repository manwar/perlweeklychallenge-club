#!/opt/homebrew/bin/gawk

BEGIN {FS=""}

{
    total = 0
    dir   = 1
    for (i = 1; i <= NF; i ++) {total += $i * (dir *= -1)}
    print total ? "false" : "true"
}
