#! /usr/bin/raku

use Test;

plan 5;

is(substringcounter('zzzz'), 10, 'example 1');
is(substringcounter('abcd'), 4, 'example 2');
is(substringcounter('xxyyxx'), 9, 'example 3');
is(substringcounter('bbbabbb'), 13, 'example 4');
is(substringcounter('m'), 1, 'example 5');

sub substringcounter($a0) {
    my $t = 0;
    my @a = $a0.comb;
    my $i = 0;
    loop {
        if ($i >= @a.elems) {
            last;
        }
        my $j = @a.elems;
        while ($j > $i) {
            if (all(@a[$i .. $j - 1]) eq @a[$i]) {
                my $tx = $j - $i;
                $t += $tx * ($tx + 1) / 2;
                $i = $j;
                last;
            }
            $j--;
        }
    }
    $t;
}
