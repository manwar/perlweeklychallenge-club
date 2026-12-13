#!/usr/bin/env perl
use v5.38;
use warnings;
use Type::Params -sigs;
use Types::Standard qw(Str);
use Math::BigInt;
use Test::More;

=head1 NAME

ch-1.pl - Letters Only Hex

=head1 SYNOPSIS

    perl ch-1.pl

=head1 DESCRIPTION

Solution for The Weekly Challenge 402, Task 1: Letters Only Hex.
Converts a decimal integer string into its uppercase hexadecimal representation,
replaces '0' with 'O' and '1' with 'I', and checks whether the resulting
string contains only letters from {A, B, C, D, E, F, I, O}. If so, returns
the string; otherwise returns an empty string.

=head1 FUNCTIONS

=head2 letters_only_hex($expr)

Converts the given decimal string C<$expr> to letters-only hex format or returns
empty string.

=cut

signature_for letters_only_hex => (
    method     => 0,
    positional => [Str],
);

sub letters_only_hex ($expr) {
    my $bn  = Math::BigInt->new($expr);
    my $hex = uc( $bn->as_hex() );
    $hex =~ s/^0X//msx;

    $hex =~ s/0/O/gmsx;
    $hex =~ s/1/I/gmsx;

    if ( $hex =~ m/^[ABCDEFIO]+$/msx ) {
        return $hex;
    }

    return '';
}

is( letters_only_hex('16'),   'IO',  'Example 1' );
is( letters_only_hex('10'),   'A',   'Example 2' );
is( letters_only_hex('2748'), 'ABC', 'Example 3' );
is( letters_only_hex('4098'), '',    'Example 4' );
done_testing();
