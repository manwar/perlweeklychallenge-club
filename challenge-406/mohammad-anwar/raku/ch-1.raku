#!/usr/bin/env raku

use Test;

my @examples =
    { in => "dig",                  out => "d1g"  },
    { in => "internationalization", out => "i18n" },
    { in => "weekly",               out => "w4y"  },
    { in => "perl",                 out => "p2l"  },
    { in => "challenge",            out => "c7e"  },
;

is abbreviate($_<in>), $_<out> for @examples;

done-testing;

sub abbreviate ($s) {
    $s.subst(/^ (.) (.+) (.)$/, -> $m {
        "{$m[0]}{$m[1].chars}{$m[2]}"
    });
}
