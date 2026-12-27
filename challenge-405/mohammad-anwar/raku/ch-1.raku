#!/usr/bin/env raku

use Test;

my @examples = (
    { in => ("ab",   "acb" ), out => "true"  },
    { in => ("1203", "1213"), out => "true"  },
    { in => ("a",    ""    ), out => "true"  },
    { in => ("cab",  "ad"  ), out => "false" },
    { in => ("abc",  "abc" ), out => "false" },
);

is one-edit(|$_<in>), $_<out> for @examples;

done-testing;

sub one-edit($s, $t) {
    my ($ls, $lt) = ($s.chars, $t.chars);
    return "false" if abs($ls - $lt) > 1;

    my ($i, $j, $edits) = (0, 0, 0);
    while $i < $ls && $j < $lt {
        if $s.substr($i, 1) eq $t.substr($j, 1) {
            $i++; $j++;
        } else {
            return "false" if ++$edits > 1;
            $i++ if $ls >= $lt; # delete or replace
            $j++ if $lt >= $ls; # insert or replace
        }
    }

    $edits += ($ls - $i) + ($lt - $j);
    return $edits == 1 ?? "true" !! "false";
}
