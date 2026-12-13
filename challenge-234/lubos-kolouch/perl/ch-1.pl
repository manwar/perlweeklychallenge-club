#!/usr/bin/env perl
use v5.38;
use warnings;
use List::Util qw(min);
use Type::Params -sigs;
use Types::Standard qw(ArrayRef Str);
use Test::More;

=head1 NAME

ch-1.pl - Common Characters

=head1 SYNOPSIS

    perl ch-1.pl

=head1 DESCRIPTION

Solution for The Weekly Challenge 234, Task 1: Common Characters.
Given an array of alphabetic words, returns all characters that appear
in every word, including duplicates.

=head1 FUNCTIONS

=head2 common_characters($words)

Returns an array reference of characters common to all words in C<$words>,
preserving duplicates according to the minimum frequency across all words.

=cut

signature_for common_characters => (
    method     => 0,
    positional => [ ArrayRef [Str] ],
);

sub common_characters ($words) {
    return [] unless @{$words};

    my @char_counts;
    for my $word ( @{$words} ) {
        my %count;
        $count{$_}++ for split //, $word;
        push @char_counts, \%count;
    }

    my @common_chars;
    my %seen;
    for my $char ( split //, $words->[0] ) {
        next if $seen{$char}++;
        my $min_count = min( map { $_->{$char} // 0 } @char_counts );
        push @common_chars, ($char) x $min_count if $min_count > 0;
    }

    return \@common_chars;
}

is_deeply( common_characters( [qw(java javascript julia)] ), [qw(j a)],   'Example 1' );
is_deeply( common_characters( [qw(bella label roller)] ),    [qw(e l l)], 'Example 2' );
is_deeply( common_characters( [qw(cool lock cook)] ),        [qw(c o)],   'Example 3' );
done_testing();
