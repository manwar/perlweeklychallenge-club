#!/usr/bin/env raku
use JSON::Fast;
use Test;

sub equal-score($str)
{
    my %m is Map = (flat 'X', 'a'..'z').antipairs;
    my @a = %m{$str.comb};
    my $sum = @a.sum;

    return False unless $sum %% 2;
    my $half = $sum div 2;

    for [\+] @a -> $s
    {
        return True  if $s == $half;
        return False if $s >  $half
    }
}

### Tests ###

my %json = from-json "../../examples/json/ch-2.json".IO.slurp;

for %json<examples>.flat -> $example
{
    is equal-score($example<in>), $example<out>, $example<name>
}
