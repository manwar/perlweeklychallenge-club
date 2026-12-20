#!/usr/bin/raku

sub MAIN(
    $str
) {
    my %layout = 'qwertyuiopasdfghjklzxcvbnm'.comb.antipairs;
    my $current = 0;
    my $totalDistance = 0;

    for $str.comb -> $char {
        my $next = %layout{$char};
        $totalDistance += ($next - $current).abs;
        $current = $next;
    }

    say $totalDistance;
}
