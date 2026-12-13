#!/usr/bin/env perl
use v5.38;
use warnings;
use Type::Params -sigs;
use Types::Standard qw(ArrayRef Str);
use Test::More;

=head1 NAME

ch-1.pl - Acronym

=head1 SYNOPSIS

    perl ch-1.pl

=head1 DESCRIPTION

Solution for The Weekly Challenge 240, Task 1: Acronym.
Given an array of words and a check string, determines whether the check string
matches the acronym formed by the first character of each word (case-insensitive).

=head1 FUNCTIONS

=head2 is_acronym($chk, $words)

Returns C<1> if C<$chk> equals the case-insensitive acronym formed from the
first letters of C<@{$words}>, or C<0> otherwise.

=cut

signature_for is_acronym => (
    method     => 0,
    positional => [ Str, ArrayRef [Str] ],
);

sub is_acronym ( $chk, $words ) {
    my $acronym = join q{}, map { lc substr $_, 0, 1 } @{$words};

    return $acronym eq lc $chk ? 1 : 0;
}

is( is_acronym( 'ppp', [qw(Perl Python Pascal)] ), 1, 'Test Case 1' );
is( is_acronym( 'rp',  [qw(Perl Raku)] ),          0, 'Test Case 2' );
is( is_acronym( 'oac', [qw(Oracle Awk C)] ),       1, 'Test Case 3' );

done_testing();
