#!/usr/bin/env raku

use Test;

my @examples =
    { in => "algorithm", out => "lgrthm"  },
    { in => "uoiea",     out => ""        },
    { in => "rhythms",   out => "rhythms" },
    { in => "baaabaa",   out => "bb"      },
    { in => "z",         out => "z"       },
;

is remove-vowels($_<in>), $_<out> for @examples;

done-testing;

sub remove-vowels($s) {
    $s.trans: <[aeiou]> => '';
}
