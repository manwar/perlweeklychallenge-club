#!/usr/bin/env raku
use JSON::Fast;
use Test;

sub abbr-magic($str)
{
    $str.subst(/(.) (.*) (.)/, { $0 ~ ($1.chars or Empty.Str) ~ $2 })
}

### Tests ###

my %json = from-json "../../examples/json/ch-1.json".IO.slurp;

for %json<examples>.flat -> $example
{
    is abbr-magic($example<in>), $example<out>, $example<name>
}
