#!/opt/homebrew/bin/gawk


{
    output = sprintf ("%X", $0)
    gsub (/0/, "O", output)
    gsub (/1/, "I", output)
    print output ~ /[0-9]/ ? "" : output
}
