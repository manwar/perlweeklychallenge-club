#!/usr/bin/env perl

# You are given a string containing only digits.

# Write a script to find out if the given number is balanced. A string
# of digits is balanced if the sum of the digits at even indices is
# equal to the sum of digits at odd indices.

use Dev::Util::Syntax;
use Test2::V0;
plan tests => 5;

use Data::Printer;

use lib '.';
use PWC;
my $json_data = get_json_data();

is( balanced_number( $_->{ in } ), $_->{ out }->[0], $_->{ name } )
    for $json_data->{ examples }->@*;

sub balanced_number {
    my $num = $_[0]->[0];
    print_inputs( $json_data->{ input_vars }, @_ );
    my $result = false;

    my ( $esum, $osum );
    for my $index ( 1 .. length($num) ) {
        if ( $index % 2 ) {
            $osum += substr( $num, $index - 1, 1 );
        }
        else {
            $esum += substr( $num, $index - 1, 1 );
        }
    }

    if ( $esum == $osum ) {
        $result = true;
    }

    print_outputs($result);
    return $result;
}
