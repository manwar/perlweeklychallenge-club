#!/usr/bin/perl
use 5.40.1;
use warnings;
use English;

sub usage {

    print<<"-USAGE-";
Usage:
  $PROGRAM_NAME <str>

    <str>    a string of 4 to 12 digits
-USAGE-

    exit 0;
}

my ($str) = @ARGV;
if (!defined $str || length $str < 4 || length $str > 12) {
    usage;
}

for my $firstLength (1..3) {
    for my $secondLength (1..3) {
        for my $thirdLength (1..3) {
            my $fourthLength = length($str) - $firstLength - $secondLength - $thirdLength;
            unless (1 <= $fourthLength <= 3) {
                next;
            }

            my @octets = (
                substr($str, 0, $firstLength),
                substr($str, $firstLength, $secondLength),
                substr($str, $firstLength + $secondLength, $thirdLength),
                substr($str, $firstLength + $secondLength + $thirdLength, $fourthLength)
            );

            my $validAddress = true;
            for my $octet (@octets) {
                if ((length $octet > 1 && $octet =~ /^0/) || $octet > 255) {
                    $validAddress = false;
                    last;
                }
            }

            if ($validAddress) {
                say join q{.}, @octets;
            }
        }
    }
}
