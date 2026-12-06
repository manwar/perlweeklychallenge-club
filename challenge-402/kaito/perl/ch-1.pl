#!/usr/bin/env perl
use strict;
use warnings;
use Math::BigInt;

sub letters_only_hex {
    my ($decimal) = @_;
    die "Expected a positive decimal integer\n"
        unless defined $decimal && $decimal =~ /\A[1-9][0-9]*\z/;
    my $hex = Math::BigInt->new($decimal)->as_hex();
    $hex =~ s/\A0x//;
    return '' if $hex =~ /[2-9]/;
    $hex =~ tr/01abcdef/OIABCDEF/;
    return $hex;
}

unless (caller) {
    die "Usage: perl ch-1.pl DECIMAL\n" unless @ARGV == 1;
    print letters_only_hex($ARGV[0]), "\n";
}
1;
