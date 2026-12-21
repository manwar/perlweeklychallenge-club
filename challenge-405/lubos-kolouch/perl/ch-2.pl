#!/usr/bin/env perl
use v5.38;
use warnings;
use experimental 'signatures';
use Test::More;

=head1 NAME

ch-2.pl - Substring Counter

=head1 SYNOPSIS

    perl ch-2.pl

=head1 DESCRIPTION

Solution for The Weekly Challenge 405, Task 2: Substring Counter.
Counts the contiguous non-empty substrings whose characters are all
identical, counting each positional occurrence separately.

=head1 FUNCTIONS

=head2 substring_counter($str)

Returns the total number of uniform substrings of C<$str>. A maximal run
of C<n> identical characters contributes C<n * (n + 1) / 2> substrings.

=cut

sub substring_counter ($str) {
    my $total = 0;
    while ( $str =~ /(.)\1*/gmsx ) {
        my $run = length $&;
        $total += $run * ( $run + 1 ) / 2;
    }
    return $total;
}

is( substring_counter('zzzz'),   10, 'Example 1' );
is( substring_counter('abcd'),   4,  'Example 2' );
is( substring_counter('xxyyxx'), 9,  'Example 3' );
is( substring_counter('bbbabbb'), 13, 'Example 4' );
is( substring_counter('m'),      1,  'Example 5' );
done_testing();
