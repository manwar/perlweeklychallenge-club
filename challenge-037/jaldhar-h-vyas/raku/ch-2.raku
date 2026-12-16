#!/usr/bin/raku
use HTTP::Tiny;

sub getMonthDaylight(Int $monthNumber) {
    my $url = "https://www.timeanddate.com/sun/uk/london?month=$monthNumber&year=2019";
    my $response = HTTP::Tiny.new.get($url);
    my $page = $response<content>.decode;
    my Int $totalDaylight = 0;

    for $page.match(/ '<tr' .*? 'data-day' .*? '>' (.*?) '<' '/' 'tr' '>' /, :g, :i) -> $matched {
        my $row = $matched[0].Str;
        my $time = $row.match(/ '<td' .*? '>' (\d ** 1..2 ':' \d\d ':' \d\d) '<' '/' 'td' '>' /);
        my ($hours, $minutes, $seconds) = $time[0].Str.split(':')».Int;
        $totalDaylight += $hours * 3600 + $minutes * 60 + $seconds;
    }

    return $totalDaylight;
}

sub formatDuration(Int $duration) {
    my $days = $duration div 86400;
    my $hours = ($duration mod 86400) div 3600;
    my $minutes = ($duration mod 3600) div 60;
    my $seconds = $duration mod 60;

    return $days
        ?? "$days days, $hours hours, $minutes minutes, $seconds seconds"
        !! "$hours hours, $minutes minutes, $seconds seconds";
}

sub MAIN {
    my $novemberDaylight = getMonthDaylight(11, 'November', 30);
    my $decemberDaylight = getMonth-daylight(12, 'December', 31);
    my $decemberHasLessDaylight = $december-daylight < $november-daylight;
    my $difference = $decemberHasLessDaylight
        ?? $novemberDaylight - $decemberDaylight
        !! $decemberDaylight - $novemberDaylight;
    my $change = $decemberHasLessDaylight ?? 'loss' !! 'gain';

    say 'November 2019 total daylight: ', formatDuration($novemberDaylight);
    say 'December 2019 total daylight: ', formatDuration($decemberDaylight);
    say "December had a daylight $change of ", formatDuration($difference),
        ' compared to November.';
}
