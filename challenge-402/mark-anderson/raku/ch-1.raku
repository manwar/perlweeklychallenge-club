#!/usr/bin/env raku
use JSON::Fast;
use Test;

sub letters-only-hex($expr)
{
    my $res = $expr.fmt("%X").trans("01" => "OI");
    return Empty.Str unless $res ~~ /^ <[ABCDEFIO]>+ $/;
    return $res
}

my %json = from-json "../../examples/json/ch-1.json".IO.slurp;

for %json<examples>.flat -> $example
{
    is letters-only-hex($example<in>), $example<out>, $example<name>
}
