#!/usr/bin/env perl
use v5.38;
use warnings;
use Type::Params -sigs;
use Types::Standard qw(Str);
use Test::More;

=head1 NAME

ch-1.pl - Vowel Extractor

=head1 SYNOPSIS

    perl ch-1.pl

=head1 DESCRIPTION

Solution for The Weekly Challenge 404, Task 1: Vowel Extractor.
Filters out every lowercase English vowel (a, e, i, o, u) from the input
string while preserving the relative order of all remaining characters.

=head1 FUNCTIONS

=head2 extract_consonants($str)

Removes all vowels C<a, e, i, o, u> from C<$str> and returns the resulting
string, or an empty string if no non-vowel characters remain.

=cut

signature_for extract_consonants => (
    method     => 0,
    positional => [Str],
);

sub extract_consonants ($str) {
    $str =~ s/[aeiou]//gmsx;
    return $str;
}

is( extract_consonants('algorithm'), 'lgrthm',  'Example 1' );
is( extract_consonants('uoiea'),     '',        'Example 2' );
is( extract_consonants('rhythms'),   'rhythms', 'Example 3' );
is( extract_consonants('baaabaa'),   'bb',      'Example 4' );
is( extract_consonants('z'),         'z',       'Example 5' );
done_testing();
