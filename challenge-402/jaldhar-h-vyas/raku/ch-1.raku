#!/usr/bin/raku

sub MAIN(
    $expr
) {
    my $output = $expr.base(16).trans('10' => 'IO');
    say $output.grep({ /\d/ }) ?? q{} !! $output;
}
