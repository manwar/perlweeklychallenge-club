#!/usr/bin/env perl

use v5.38;
use Test::More;

my @examples = (
    { in => "dig",                   out => "d1g" },
    { in => "internationalization", out => "i18n" },
    { in => "weekly",               out => "w4y"  },
    { in => "perl",                 out => "p2l"  },
    { in => "challenge",            out => "c7e"  },
);

is abbreviate($_->{in}), $_->{out} foreach @examples;

done_testing;

sub abbreviate($s) {
    $s =~ s/^(.)(.+)(.)$/$1 . length($2) . $3/er;
}
