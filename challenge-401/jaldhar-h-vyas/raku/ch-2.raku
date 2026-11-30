#!/usr/bin/raku

sub MAIN(
    $str
) {
    my %charCounts;
    for $str.comb -> $char {
        %charCounts{$char}++;
    }

    my @digitWords = (
        ['z', 'zero', 0],
        ['w', 'two', 2],
        ['u', 'four', 4],
        ['x', 'six', 6],
        ['g', 'eight', 8],
        ['o', 'one', 1],
        ['h', 'three', 3],
        ['f', 'five', 5],
        ['s', 'seven', 7],
        ['i', 'nine', 9],
    );

    my %digitCounts;
    for @digitWords -> ($keyChar, $word, $digit) {
        my $count = %charCounts{$keyChar} // 0;
        %digitCounts{$digit} = $count;

        for $word.comb -> $char {
            %charCounts{$char} -= $count;
        }
    }

    my $output = q{};
    for 0..9 -> $digit {
        $output ~= $digit x (%digitCounts{$digit} // 0);
    }
    say $output;
}
