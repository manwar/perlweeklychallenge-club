use v6;

sub proc($str) {
    say "Input: $str";
    my $len = $str.chars - 2;
    my $o = $len > 0 ?? substr($str, 0, 1) ~ $len ~ substr($str, *-1) !! $str;
    say "Output: $o";
}

my $str = "dig";
proc($str);
$str= "internationalization";
proc($str);
$str = "weekly";
proc($str);
$str = "perl";
proc($str);
$str = "challenge";
proc($str);
