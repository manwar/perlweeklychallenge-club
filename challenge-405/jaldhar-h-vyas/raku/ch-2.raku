#!/usr/bin/raku


sub MAIN(
    Str $str
) {
    my $length = $str.chars;
    my $count = 0;

    for 1 .. $length -> $i {
        for 0 .. $length - $i -> $start {
            my $substring = $str.substr($start, $i);
            my $firstChar = $substring.substr(0, 1);
            if $substring.match(/^ $($firstChar)+ $/) {
                $count++;
            }
        }
    }

    say $count;
}
