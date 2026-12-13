#!/usr/bin/env perl
use v5.38;
use warnings;
use Type::Params -sigs;
use Types::Standard qw(ArrayRef Str);
use Test::More;

=head1 NAME

ch-1.pl - Similar Words

=head1 SYNOPSIS

    perl ch-1.pl

=head1 DESCRIPTION

Solution for The Weekly Challenge 233, Task 1: Similar Words.
Given an array of words made up of alphabets only, finds the number of pairs
of similar words. Two words are similar if they consist of the same characters.

=head1 FUNCTIONS

=head2 similar_words($words)

Counts the number of pairs of similar words in the given arrayref C<$words>.

=cut

signature_for similar_words => (
    method     => 0,
    positional => [ ArrayRef [Str] ],
);

sub similar_words ($words) {
    my %count;

    # Convert words into a canonical string of unique sorted characters
    for my $word ( @{$words} ) {
        my %chars = map { $_ => 1 } split //, $word;
        my $sig   = join q{}, sort keys %chars;
        $count{$sig}++;
    }

    my $total = 0;
    for my $v ( values %count ) {
        $total += $v * ( $v - 1 ) / 2;
    }

    return $total;
}

is( similar_words( [ 'aba',  'aabb', 'abcd', 'bac', 'aabc' ] ), 2, 'Example 1' );
is( similar_words( [ 'aabb', 'ab',   'ba' ] ),                  3, 'Example 2' );
is( similar_words( [ 'nba',  'cba',  'dba' ] ),                 0, 'Example 3' );
done_testing();
