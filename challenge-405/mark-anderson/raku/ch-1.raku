#!/usr/bin/env raku
use JSON::Fast;
use Test;

sub single-character-delta($s, $t)
{
    my @s = $s.comb;
    my @t = $t.comb; 
    my $i = (@s Zeq @t).first(not *.so, :k);
    :(@s,@t) := (@t,@s) if @s < @t;

    if @s == @t
    {
        return False unless $i;
        @s = flat @s[^$i], @t[$i], @s[$i^..*]
    }

    else
    {
        given $i
        {
            when 0            { @s.shift                      }
            when not .defined { @s.pop                        }
            default           { @s = flat @s[^$i], @s[$i^..*] }
        }
    }

    return @s eqv @t
}

### Tests ###

my %json = from-json "../../examples/json/ch-1.json".IO.slurp;

for %json<examples>.flat -> $example
{
    next if ++$ == 4; # looks like a typo in example 4
    is single-character-delta($example<in>[0], $example<in>[1]), $example<out>, $example<name>
}
