#!/usr/bin/env perl
use v5.38;
use warnings;
use List::Util qw(all);
use Type::Params -sigs;
use Types::Standard qw(ArrayRef Str);
use Test::More;

=head1 NAME

ch-2.pl - Consistent Strings

=head1 SYNOPSIS

    perl ch-2.pl

=head1 DESCRIPTION

Solution for The Weekly Challenge 239, Task 2: Consistent Strings.
Given an allowed string of distinct characters and an array of strings,
counts how many strings in the array consist solely of allowed characters.

=head1 FUNCTIONS

=head2 count_consistent_strings($allowed, $strings)

Returns the count of strings in C<@{$strings}> whose characters all appear
in C<$allowed>.

=cut

signature_for count_consistent_strings => (
    method     => 0,
    positional => [ Str, ArrayRef [Str] ],
);

sub count_consistent_strings ( $allowed, $strings ) {
    my %allowed_chars = map { $_ => 1 } split //, $allowed;
    my $count         = 0;

    for my $str ( @{$strings} ) {
        $count++ if all { exists $allowed_chars{$_} } split //, $str;
    }

    return $count;
}

is( count_consistent_strings( 'ab',  [qw(ad bd aaab baa badab)] ),     2, 'Test Case 1' );
is( count_consistent_strings( 'abc', [qw(a b c ab ac bc abc)] ),       7, 'Test Case 2' );
is( count_consistent_strings( 'cad', [qw(cc acd b ba bac bad ac d)] ), 4, 'Test Case 3' );

done_testing();
