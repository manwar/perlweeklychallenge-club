#!/usr/bin/env perl

# You are given a positive integer.

# Write a script to convert each digit in the given integer into its
# equivalent lowercase English word (‘zero’ to ’nine’) and
# return count of letters that appear odd number of times.

use Dev::Util::Syntax;
use Test2::V0;
plan tests => 5;

use Data::Printer;

use lib '.';
use PWC;
my $json_data = get_json_data();

my %nums = (
             0 => 'zero',
             1 => 'one',
             2 => 'two',
             3 => 'three',
             4 => 'four',
             5 => 'five',
             6 => 'six',
             7 => 'seven',
             8 => 'eight',
             9 => 'nine',
           );

is( odd_letters( $_->{ in } ), $_->{ out }->[0], $_->{ name } )
    for $json_data->{ examples }->@*;

sub odd_letters {
    my $int = $_[0]->[0];
    print_inputs( $json_data->{ input_vars }, @_ );
    my $result = q{};
    my $words  = q{};
    my %counts = ();

    while ( $int =~ m|(.)|g ) {
        my $digit = $1;
        my $word  = $nums{ $digit };
        $words .= $word;
    }

    while ( $words =~ m|(.)|g){
        my $letter = $1;
        $counts{$letter}++;
    }

    my @freq = grep { $counts{$_} % 2 } sort keys %counts;
    $result = scalar @freq;

    print_outputs($result);
    return $result;
}
