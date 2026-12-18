#!/usr/bin/env perl

# The Weekly Challenge 404, task 1: Vowel Extractor
# Pass words on the command line, or run without arguments for the tests.
use v5.16;
use warnings;

sub without_vowels {
    # /d deletes matches. /r gives us a string, not a count of deletions,
    # and leaves the caller's string alone.
    return $_[0] =~ tr/aeiou//dr;
}

if (@ARGV) {
    say without_vowels($_) for @ARGV;
    exit;
}

require Test::More;
my @examples = (
    [ algorithm => 'lgrthm' ], [ uoiea => '' ], [ rhythms => 'rhythms' ],
    [ baaabaa => 'bb' ], [ z => 'z' ], [ '' => '' ], [ queue => 'q' ],
    [ abecidofu => 'bcdf' ],
);
for my $case (@examples) {
    my ($input, $expected) = @$case;
    Test::More::is(without_vowels($input), $expected, "filter '$input'");
}
Test::More::done_testing();
