#!/usr/bin/raku

sub MAIN(
    *@words
) {
    my @prefixes;

    for @words -> $word {
        my $shortestPrefix;

        for 1 .. $word.chars -> $prefixLength {
            my $prefix = $word.substr(0, $prefixLength);
            if @words.grep({ .starts-with($prefix) }).elems == 1 {
                $shortestPrefix = $prefix;
                last;
            }
        }

        @prefixes.push($shortestPrefix);
    }

    say q{[ }, @prefixes.map({ "\"$_\"" }).join(q{, }), q{ ]};
}
