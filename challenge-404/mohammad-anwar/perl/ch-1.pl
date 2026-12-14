#!/usr/bin/env perl

use v5.38;
use Test::More;

my @examples = (
    { in => "algorithm", out => "lgrthm"  },
    { in => "uoiea",     out => ""        },
    { in => "rhythms",   out => "rhythms" },
    { in => "baaabaa",   out => "bb"      },
    { in => "z",         out => "z"       },
);

is remove_vowels($_->{in}), $_->{out} foreach @examples;

done_testing;

sub remove_vowels($s) {
    $s =~ tr/aeiou//d;
    return $s;
}
