#!/usr/bin/env raku
use JSON::Fast;
use Test;

sub csr($str, @dirs)
{
    @dirs.map: { .head .= trans("01" => "+-") }
    my $r = sum @dirs>>.join;
    $str.comb.cache.rotate($r).join
}

my %json = from-json "../../examples/json/ch-2.json".IO.slurp;

for %json<examples>.flat -> $example
{
    is csr($example<in>.head, $example<in>.tail), $example<out>, $example<name>
}
