#!/usr/bin/env perl

use v5.38;
use Test::More;

my @examples = (
    { in => ["ab",   "acb" ], out => "true"  },
    { in => ["1203", "1213"], out => "true"  },
    { in => ["a",    ""    ], out => "true"  },
    { in => ["cab",  "ad"  ], out => "false" },
    { in => ["abc",  "abc" ], out => "false" },
);

is one_edit(@{$_->{in}}), $_->{out} foreach @examples;

done_testing;

sub one_edit($s, $t) {
    my ($ls, $lt) = (length $s, length $t);
    return "false" if abs($ls - $lt) > 1;

    my ($i, $j, $edits) = (0, 0, 0);
    while ($i < $ls && $j < $lt) {
        if (substr($s, $i, 1) eq substr($t, $j, 1)) {
            $i++; $j++;
        } else {
            return "false" if ++$edits > 1;
            $i++ if $ls >= $lt; # delete or replace
            $j++ if $lt >= $ls; # insert or replace
        }
    }

    $edits += ($ls - $i) + ($lt - $j);
    return $edits == 1 ? "true" : "false";
}
