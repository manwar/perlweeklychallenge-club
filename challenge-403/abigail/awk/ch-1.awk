#!/opt/homebrew/bin/gawk

FS=""

BEGIN {
    split ("zero one two thr four five six svn eigth ie", words, " ")
}

{
    delete counts
    for (i = 1; i <= NF; i ++) {
        split (words [$i + 1], letters, "")
        for (j in letters) {counts [letters [j]] ++}
    }
    odds = 0
    for (ch in counts) {odds += counts [ch] % 2}
    print odds
}
