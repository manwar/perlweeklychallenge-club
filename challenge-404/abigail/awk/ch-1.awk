#!/opt/homebrew/bin/gawk

{
    gsub (/[aeiou]/, "")
    print
}
