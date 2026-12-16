#!/usr/bin/perl
use 5.40.1;
use warnings;
use DateTime;
use DateTime::Format::Strptime;
use WWW::Mechanize;

sub getMonthDaylight($monthNumber) {
    my $url = "https://www.timeanddate.com/sun/uk/london?month=$monthNumber&year=2019";
    my $browser = WWW::Mechanize->new();
    my $timeParser = DateTime::Format::Strptime->new(
        pattern   => '%H:%M:%S',
        time_zone => 'floating',
    );

    my $midnight = DateTime->new(
        year      => 1,
        month     => 1,
        day       => 1,
        time_zone => 'floating',
    );

    $browser->get($url);
    my $page = $browser->content;
    my $totalDaylight = $midnight->clone();

    while ($page =~ m{<tr\b[^>]*\bdata-day=["']?\d+["']?[^>]*>(.*?)</tr>}sg) {
        my $row = $1;
        my @daylightValues = $row =~ m{<td\b[^>]*>(\d{1,2}:\d{2}:\d{2})</td>}g;

        my $daylightTime = $timeParser->parse_datetime($daylightValues[0]);

        $totalDaylight->add_duration(
            $daylightTime->subtract_datetime($midnight)
        );
    }

    return ($totalDaylight, $totalDaylight->subtract_datetime($midnight));
}

sub formatDuration($duration) {
    my ($days, $hours, $minutes, $seconds) =
        $duration->in_units(qw(days hours minutes seconds));

    return $days ? "$days days, $hours hours, $minutes minutes, $seconds seconds"
                 : "$hours hours, $minutes minutes, $seconds seconds";
}

my ($novemberDaylight, $novemberDuration) = getMonthDaylight(11);
my ($decemberDaylight, $decemberDuration) = getMonthDaylight(12);
my $decemberHasLessDaylight = $decemberDaylight < $novemberDaylight;
my $difference = $decemberHasLessDaylight
    ? $novemberDaylight->subtract_datetime($decemberDaylight)
    : $decemberDaylight->subtract_datetime($novemberDaylight);
my $change = $decemberHasLessDaylight ? 'loss' : 'gain';

say 'November 2019 total daylight: ', formatDuration($novemberDuration);
say 'December 2019 total daylight: ', formatDuration($decemberDuration);
say "December had a daylight $change of ", formatDuration($difference),
    ' compared to November.';
