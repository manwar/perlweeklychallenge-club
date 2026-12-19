use v5.38;

my $layout = "qwertyuiopasdfghjklzxcvbnm";

sub proc($s) {
    say "Input: \$str = $s";
    my $cnt = 0;
    my @d = split '', $s;
    my $prevind = 0;
    for my $letter (@d) {
	my $currind = index($layout, $letter);
	$cnt += abs($currind - $prevind);
	$prevind = $currind;
    }
    say "Output: $cnt";
}

my $str = "top";
proc($str);
$str = "reed";
proc($str);
$str = "zap";
proc($str);
$str = "qqq";
proc($str);
$str = "wer";
proc($str);
