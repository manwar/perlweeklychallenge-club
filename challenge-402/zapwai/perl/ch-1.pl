use v5.38;
sub proc($expr) {
    say "Input: \$expr = $expr";
    my $o = sprintf("%x", $expr);
    $o =~ s/1/I/g;
    $o =~ s/0/O/g;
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
