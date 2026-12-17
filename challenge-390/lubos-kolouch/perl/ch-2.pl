#!/usr/bin/env perl
use v5.38;
use warnings;
use experimental 'signatures';

=pod

=head1 NAME

ch-2.pl - Smallest String

=head1 SYNOPSIS

  perl ch-2.pl   # runs the embedded tests
  perl ch-2.pl dbca 1

=head1 DESCRIPTION

Given a string C<$s> and an integer C<$k E<gt> 0>, repeatedly choose one of
the first C<$k> letters and append it to the end of the string. Return the
lexicographically smallest string that can be obtained this way.

=cut

sub smallest_string ( $s, $k ) {
    my $len = length($s);
    return $s if $len <= 1;

    if ( $k > 1 ) {
        # With k >= 2, any permutation can be achieved (equivalent to Bubble Sort rotations)
        return join( '', sort split //, $s );
    }

    # With k == 1, only cyclic rotations are possible
    my $smallest = $s;
    my $curr     = $s;

    for ( 1 .. $len - 1 ) {
        $curr     = substr( $curr, 1 ) . substr( $curr, 0, 1 );
        $smallest = $curr if $curr lt $smallest;
    }

    return $smallest;
}

# Embedded tests
if ( !@ARGV ) {
    require Test::More;
    Test::More->import();

    is( smallest_string( "dbca",     1 ), "adbc",     "Example 1" );
    is( smallest_string( "geeks",    2 ), "eegks",    "Example 2" );
    is( smallest_string( "cbaed",    3 ), "abcde",    "Example 3" );
    is( smallest_string( "fedcba",   4 ), "abcdef",   "Example 4" );
    is( smallest_string( "perl",     1 ), "erlp",     "Example 5" );
    is( smallest_string( "oloolooo", 1 ), "looloooo", "Example 6" );
    is( smallest_string( "oloooolo", 1 ), "looloooo", "Example 7" );

    done_testing();
}
else {
    my $s = $ARGV[0];
    my $k = int( $ARGV[1] // 1 );
    say smallest_string( $s, $k );
}
