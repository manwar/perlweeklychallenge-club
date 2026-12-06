#!/usr/bin/raku

sub MAIN(
    $str,
    *@directions
) {
    my @chars = $str.comb;
    for @directions.map({ $_.words }) -> [$direction, $amount] {
        @chars = @chars.rotate( $direction == 1 ?? -$amount !! $amount);
    }
    @chars.join.say;
}
