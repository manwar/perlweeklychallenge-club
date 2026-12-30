#! /usr/bin/raku

use Test;

plan 5;

is(equalscore('aa'), True, 'example 1');
is(equalscore('az'), False, 'example 2');
is(equalscore('fcba'), True, 'example 3');
is(equalscore('aaaa'), True, 'example 4');
is(equalscore('abed'), False, 'example 5');

sub equalscore($a0) {
    my $achar = 'a'.ord - 1;
    my @a = $a0.comb.map({ $_.ord - $achar });
    my $t = @a.sum;
    if ($t % 2 != 0) {
        return False;
    }
    my $t2 = $t / 2;
    my $ta = 0;
    for @a -> $c {
        $ta += $c;
        if ($ta == $t2) {
            return True;
        }
        if ($ta > $t2) {
            last;
        }
    }
    False;
}
