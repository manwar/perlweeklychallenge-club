#!/usr/bin/raku

sub MAIN(
) {
    my $year = 2019;
    my @monthNames = < Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec >;

    for 1..12 -> $month {
        my $date = Date.new($year, $month, 1);
        my $weekdayCount = 0;

        while $date.month == $month {
            if ($date.day-of-week) <= 5 {
                $weekdayCount++;
            }
            $date = $date.succ;
        }

        say "@monthNames[$month - 1]: $weekdayCount days";
    }
}