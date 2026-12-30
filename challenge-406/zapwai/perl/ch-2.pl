use v5.38;

sub score($s) {
    my $alph = ".abcdefghijklmnopqrstuvwxyz";
    my @l = split '', $s;
    my $sum = 0;
    for my $letter (@l) {
	$sum += index($alph, $letter);
    }
    return $sum;
}

sub proc($str) {
    say "Input: $str";
    my $len = length($str);
    my $o = "false";
    for my $i (1 .. $len - 1) {
	my $pre = substr($str, 0, $i);
	my $post = substr($str, $i);
	if (score($pre) == score($post)) {
	    $o = "true";
	    last;
	}
    }
    say "Output: $o";
}

my $str = "aa";
proc($str);
$str= "az";
proc($str);
$str = "fcba";
proc($str);
$str = "aaaa";
proc($str);
$str = "abed";
proc($str);
