#!/usr/bin/env raku
use JSON::Fast;
use Test;

sub substring-counter($str)
{
    sum ([\+] 0..*)[($str ~~ m:g/(.) $0*/)>>.chars]
}

### Tests ###

my %json = from-json "../../examples/json/ch-2.json".IO.slurp;

for %json<examples>.flat -> $example
{
    is substring-counter($example<in>), $example<out>, $example<name>
}
