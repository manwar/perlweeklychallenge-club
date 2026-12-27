#!/usr/bin/raku

sub MAIN(
    $n
) {
    my $sequence = q{};

    for 1 .. $n {
        my $reversed = $sequence.flip;
        my $switched = $reversed.trans('01' => '10');

        $sequence ~= "0$switched";
    }

    $sequence.say;
}
