#!/usr/bin/env raku

use Test;

my @examples =
    { in => "16",          out => "IO"        },
    { in => "10",          out => "A"         },
    { in => "2748",        out => "ABC"       },
    { in => "4098",        out => ""          },
    { in => "68719476735", out => "FFFFFFFFF" },
;

is letter-only-hex($_<in>), $_<out> for @examples;

done-testing;

sub letter-only-hex(Str $expr --> Str) {
    my $hex = $expr.Int.base(16).uc;
    return "" if $hex ~~ /<[2..9]>/;
    $hex ~~ tr/01/OI/;
    return $hex;
}
