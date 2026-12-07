#!/usr/bin/env raku
use JSON::Fast;
use Test;

sub balanced-number($num)
{
    my ($even, $odd) = (0, 0);

    my @num = $num.comb; 
    @num.push(0) if @num.elems % 2;
 
    for @num -> $e, $o
    {
        $even += $e;
        $odd  += $o
    }

    $even == $odd
}

sub balanced-number-v2($num)
{
    my @num = $num.comb;
    @num[0,2...*].sum == @num[1,3...*].sum
}

sub balanced-number-v3($num)
{
    my %h = $num.comb.pairs.classify(*.key % 2, :as(*.value));
    %h<0>.sum == %h<1>.sum
}

sub balanced-number-v4($num)
{
    my $ops = flat <- +> xx *;
    0 == EVAL roundrobin $num.comb, $ops.head($num.chars-1)
}

### Tests ###

my %json = from-json "../../examples/json/ch-2.json".IO.slurp;

for &balanced-number, &balanced-number-v2, &balanced-number-v3, &balanced-number-v4
{
    for %json<examples>.flat -> $example
    {
        is .($example<in>), $example<out>, $example<name>
    }
}
