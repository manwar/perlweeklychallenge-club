#!/usr/bin/env raku
use JSON::Fast;
use Test;

sub vowel-extractor($str)
{
    $str.subst(/<[aeiou]>/, :g)
}

### Tests ###

my %json = from-json "../../examples/json/ch-1.json".IO.slurp;

for %json<examples>.flat -> $example
{
    is vowel-extractor($example<in>), $example<out>, $example<name>
}
