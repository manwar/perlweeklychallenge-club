#!/usr/bin/perl
use 5.40.1;
use warnings;
use English;

sub usage {

    print<<"-USAGE-";
Usage:
  $PROGRAM_NAME [<nums> ...]

    [<nums> ...]    a list of 4 or more numbers
-USAGE-

    exit 0;
}

my @nums = @ARGV;
if (scalar @nums < 4) {
    usage;
}

my $maxProduct = 0;
my $maxStart = 0;
my $maxEnd = 0;

for my $start (0 .. scalar @nums - 1) {
    my $product = 1;

    for my $end ($start .. scalar @nums - 1) {
        $product *= $nums[$end];
        if ($product > $maxProduct) {
            $maxProduct = $product;
            $maxStart = $start;
            $maxEnd = $end;
        }
    }
}

say q{[}, (join q{, }, @nums[$maxStart .. $maxEnd]), q{]};
