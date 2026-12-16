#!/usr/bin/perl
use 5.40.1;
use warnings;
use DateTime;

my $year = 2019;
my @monthNames = qw/ Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec /;

for my $month (1..12) {
    my $date = DateTime->new(year => $year, month => $month, day => 1);
    my $weekdayCount = 0;

    while ($date->month == $month) {
        if ($date->day_of_week <= 5) {
            $weekdayCount++;
        }
        $date->add(days => 1);
    }

    say "$monthNames[$month - 1]: $weekdayCount days";
}

