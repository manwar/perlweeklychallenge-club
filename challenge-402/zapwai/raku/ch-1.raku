use v6;
sub proc($expr) {
    say "Input: \$expr = $expr";
    my $o = sprintf("%x", $expr);
    $o ~~ s :g /1/I/;
    $o ~~ s :g /0/O/;
    $o = uc($o);
    say "Output: $o";
}
my $expr = "16";
proc($expr);
$expr = "10";
proc($expr);
$expr = "2748";
proc($expr);
$expr = "4098";
proc($expr);
$expr = "68719476735";
proc($expr);
