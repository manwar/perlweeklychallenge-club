#!/usr/bin/env perl
use v5.38;
use warnings;
use Type::Params -sigs;
use Types::Standard qw(Int);
use Time::Local qw(timelocal);
use Test::More;

=head1 NAME

ch-1.pl - Seize The Day

=head1 SYNOPSIS

    perl ch-1.pl

=head1 DESCRIPTION

Solution for The Weekly Challenge 237, Task 1: Seize The Day.
Given a year, month, weekday occurrence of the month, and day of week
(1 = Monday .. 7 = Sunday), returns the day of the month, or 0 if that
occurrence does not exist in the given month.

=head1 FUNCTIONS

=head2 find_day($year, $month, $weekday_of_month, $day_of_week)

Returns the day of the month for the C<$weekday_of_month>-th occurrence of
C<$day_of_week> in C<$year>/C<$month>, or C<0> if it falls outside the month.

=cut

signature_for find_day => (
    method     => 0,
    positional => [ Int, Int, Int, Int ],
);

sub find_day ( $year, $month, $weekday_of_month, $day_of_week ) {
    my $first_day         = timelocal( 0, 0, 0, 1, $month - 1, $year );
    my $first_day_of_week = ( localtime($first_day) )[6];
    my $days_diff         = ( $day_of_week - $first_day_of_week ) % 7;
    my $first_occurrence  = $first_day + ( $days_diff * 86_400 );
    my $nth_occurrence    = $first_occurrence + ( ( $weekday_of_month - 1 ) * 7 * 86_400 );

    my @parts = localtime($nth_occurrence);
    return $parts[4] == $month - 1 ? $parts[3] : 0;
}

is( find_day( 2024, 4,  3, 2 ), 16, 'Example 1' );
is( find_day( 2025, 10, 2, 4 ), 9,  'Example 2' );
is( find_day( 2026, 8,  5, 3 ), 0,  'Example 3' );
done_testing();
