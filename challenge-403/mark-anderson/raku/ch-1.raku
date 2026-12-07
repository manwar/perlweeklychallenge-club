#!/usr/bin/env raku
use JSON::Fast;
use Test;

sub odd-letters($int)
{
    $int.trans(^10 => <zero one two three four five six seven eight nine>)
        .comb
        .Bag
        .grep(*.value % 2)
        .Map
        .keys
        .elems
}

### Tests ###

my %json = from-json "../../examples/json/ch-1.json".IO.slurp;

for %json<examples>.flat -> $example
{
    is odd-letters($example<in>), $example<out>, $example<name>
}
