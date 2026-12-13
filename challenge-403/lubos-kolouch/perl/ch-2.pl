#!/usr/bin/env perl
use v5.38;
use warnings;
use feature 'signatures';
no warnings 'experimental::signatures';
## no critic (Subroutines::ProhibitSubroutinePrototypes)

use Type::Params    qw(compile);
use Types::Standard qw(Str);

=pod

=head1 NAME

ch-2.pl - Balanced Number (PWC 403 Task 2)

=head1 DESCRIPTION

A digit string is balanced when the sums at even zero-based indices and odd
zero-based indices are equal.

=cut

my $ARGS_CHECK = compile(Str);

sub is_balanced ($number) {
    ($number) = $ARGS_CHECK->($number);
    die "Expected a non-empty string of digits\n" if $number !~ /\A[0-9]+\z/;

    my ( $even, $odd ) = ( 0, 0 );
    my @digits = split //, $number;
    for my $index ( 0 .. $#digits ) {
        if ( $index % 2 == 0 ) { $even += $digits[$index] }
        else                    { $odd  += $digits[$index] }
    }
    return $even == $odd ? 'true' : 'false';
}

sub _run_tests {
    require Test::More;
    Test::More->import;
    my @cases = (
        [ 'Example 1', '11',     'true' ],
        [ 'Example 2', '4202',   'true' ],
        [ 'Example 3', '25',     'false' ],
        [ 'Example 4', '937186', 'false' ],
    );
    Test::More::plan( tests => scalar @cases );
    Test::More::is( is_balanced( $_->[1] ), $_->[2], $_->[0] ) for @cases;
}

if (@ARGV) {
    say 'Output: ' . is_balanced($ARGV[0]);
}
else {
    _run_tests();
}

=pod

=head1 FUNCTIONS

=head2 is_balanced($number)

Returns C<true> when the two alternating positional sums match, otherwise
C<false>.

=cut
