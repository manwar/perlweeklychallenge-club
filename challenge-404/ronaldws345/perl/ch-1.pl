#!/usr/bin/env perl
#

use v5.38;
use Test::More;

################################################
# Most of it copied from Mohammed Anwar but
# added check for valid string parameter.
#
# Did not know about Perl regex //a
# modifier and using here first time.
################################################

my @examples = (
    { in => "algorithm", out => "lgrthm"  },
    { in => "uoiea",     out => ""        },
    { in => "rhythms",   out => "rhythms" },
    { in => "baaabaa",   out => "bb"      },
    { in => "z",         out => "z"       },
);

is remove_vowels($_->{in}), $_->{out} foreach @examples;

my @invalid = ('ABC', '345', "can't", undef);
for my $i (@invalid) {
    eval { remove_vowels($i) }
    my $e = $@ // '';
    ok ( $e =~ /\binvalid\b.*\bstring\b/ );
}

done_testing;

sub remove_vowels($s) {
    if (not defined $s or 
        $s !~ /^[[:lower:][:space:]]*$/a
    ) {
        die "invalid input string for remove_vowels";
    }
    $s =~ tr/aeiou//d;
    return $s;
}

