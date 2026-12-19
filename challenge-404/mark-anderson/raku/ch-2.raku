#!/usr/bin/env raku
use JSON::Fast;
use Test;

sub total-distance($str)
{
    my %m is Map = <q w e r t y u i o p a s d
                    f g h j k l z x c v b n m>.antipairs;

    (0, %m{ $str.comb }).flat
                        .rotor(2 => -1)
                        .flat
                        .map({ abs($^a - $^b) })
                        .sum
}

### Tests ###

my %json = from-json "../../examples/json/ch-2.json".IO.slurp;

for %json<examples>.flat -> $example
{
    is total-distance($example<in>), $example<out>, $example<name>
}
