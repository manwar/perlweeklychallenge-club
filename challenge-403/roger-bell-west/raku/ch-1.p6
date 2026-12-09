#! /usr/bin/raku

use Test;

plan 5;

is(oddletters(5), 4, 'example 1');
is(oddletters(33), 0, 'example 2');
is(oddletters(12), 4, 'example 3');
is(oddletters(204), 7, 'example 4');
is(oddletters(123), 5, 'example 5');

sub oddletters($a0) {
    my @digits = [
        "zero",
        "one",
        "two",
        "three",
        "four",
        "five",
        "six",
        "seven",
        "eight",
        "nine"
    ];
    my %c = BagHash.new;
    my $a = $a0;
    loop {
        my $d = $a % 10;
        for @digits[$d].comb -> $ch {
            %c{$ch}++;
        }
        $a div= 10;
        if ($a == 0) {
            last;
        }
    }
    %c.values.grep({$_ % 2 != 0}).elems;
}
