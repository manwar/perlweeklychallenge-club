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

ch-1.pl - Odd Letters (PWC 403 Task 1)

=head1 DESCRIPTION

Convert each digit in a positive integer to its English word, concatenate the
words, and return the number of letters that occur an odd number of times.

=cut

my $ARGS_CHECK = compile(Str);
my @WORDS = qw(zero one two three four five six seven eight nine);

sub odd_letters ($number) {
    ($number) = $ARGS_CHECK->($number);
    die "Expected a positive integer\n" if $number !~ /\A[0-9]+\z/ || $number =~ /\A0+\z/;

    my %odd;
    for my $digit (split //, $number) {
        my $word = $WORDS[$digit];
        $odd{$_} = !$odd{$_} for split //, $word;
    }
    return scalar grep { $_ } values %odd;
}

sub _run_tests {
    require Test::More;
    Test::More->import;
    my @cases = (
        [ 'Example 1', '5', 4 ],
        [ 'Example 2', '33', 0 ],
        [ 'Example 3', '12', 4 ],
        [ 'Example 4', '204', 7 ],
        [ 'Example 5', '123', 5 ],
    );
    Test::More::plan( tests => scalar @cases );
    Test::More::is( odd_letters( $_->[1] ), $_->[2], $_->[0] ) for @cases;
}

if (@ARGV) {
    say 'Output: ' . odd_letters($ARGV[0]);
}
else {
    _run_tests();
}

=pod

=head1 FUNCTIONS

=head2 odd_letters($number)

Returns the number of letters whose frequencies in the concatenated digit words
are odd.

=cut
