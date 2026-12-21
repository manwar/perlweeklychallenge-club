#!/usr/bin/env perl
use v5.38;
use warnings;
use experimental 'signatures';
use Test::More;

=head1 NAME

ch-1.pl - Single Character Delta

=head1 SYNOPSIS

    perl ch-1.pl

=head1 DESCRIPTION

Solution for The Weekly Challenge 405, Task 1: Single Character Delta.
Determines whether the source string can be transformed into the target
string using exactly one operation: insert, delete, or replace a single
character.

=head1 FUNCTIONS

=head2 single_character_delta($source, $target)

Returns 1 if C<$source> can be turned into C<$target> with exactly one
single-character insert, delete, or replace operation, and 0 otherwise.

=cut

sub single_character_delta ( $source, $target ) {
    my $len_source = length $source;
    my $len_target = length $target;
    return 0 if abs( $len_source - $len_target ) > 1;

    if ( $len_source == $len_target ) {
        my $diffs = 0;
        for my $i ( 0 .. $len_source - 1 ) {
            $diffs++ if substr( $source, $i, 1 ) ne substr( $target, $i, 1 );
            return 0 if $diffs > 1;
        }
        return $diffs == 1 ? 1 : 0;
    }

    my ( $shorter, $longer ) =
        $len_source < $len_target ? ( $source, $target ) : ( $target, $source );
    my $i       = 0;
    my $j       = 0;
    my $skipped = 0;
    while ( $i < length $shorter ) {
        if ( substr( $shorter, $i, 1 ) eq substr( $longer, $j, 1 ) ) {
            $i++;
            $j++;
        }
        else {
            return 0 if $skipped;
            $skipped = 1;
            $j++;
        }
    }
    return 1;
}

is( single_character_delta( 'ab',   'acb'  ), 1, 'Example 1' );
is( single_character_delta( '1203', '1213' ), 1, 'Example 2' );
is( single_character_delta( 'a',    ''     ), 1, 'Example 3' );
is( single_character_delta( 'cab',  'ad'   ), 0, 'Example 4' );
is( single_character_delta( 'abc',  'abc'  ), 0, 'Example 5' );
done_testing();
