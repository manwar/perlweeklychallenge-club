#!/usr/bin/env perl
use v5.38;
use warnings;
use Type::Params -sigs;
use Types::Standard qw(Str);
use Test::More;

=head1 NAME

ch-2.pl - Total Distance

=head1 SYNOPSIS

    perl ch-2.pl

=head1 DESCRIPTION

Solution for The Weekly Challenge 404, Task 2: Total Distance.
Computes the total distance a single pointer travels starting from index 0
to type each character of the given string sequentially on the QWERTY layout
'qwertyuiopasdfghjklzxcvbnm'.

=head1 FUNCTIONS

=head2 total_distance($str)

Calculates the total absolute index movement across all characters in C<$str>.

=cut

my $LAYOUT = 'qwertyuiopasdfghjklzxcvbnm';
my %POS    = map { substr( $LAYOUT, $_, 1 ) => $_ } 0 .. length($LAYOUT) - 1;

signature_for total_distance => (
    method     => 0,
    positional => [Str],
);

sub total_distance ($str) {
    my $pos   = 0;
    my $total = 0;

    for my $ch ( split //msx, $str ) {
        my $next_pos = $POS{$ch};
        $total += abs( $pos - $next_pos );
        $pos = $next_pos;
    }

    return $total;
}

is( total_distance('top'),  9,  'Example 1' );
is( total_distance('reed'), 14, 'Example 2' );
is( total_distance('zap'),  29, 'Example 3' );
is( total_distance('qqq'),  0,  'Example 4' );
is( total_distance('wer'),  3,  'Example 5' );
done_testing();
