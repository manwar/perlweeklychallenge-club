use v6;

sub score($s) {
    my $alph = ".abcdefghijklmnopqrstuvwxyz";
    my @l = $s.comb;
    my $sum = 0;
    for @l -> $letter {
	$sum += index($alph, $letter);
    }
    return $sum;
}

sub proc($str) {
    say "Input: $str";
    my $len = $str.chars;
    my $o = "false";
    for 1 .. $len - 1 -> $i {
	my $pre = substr($str, 0, $i);
	my $post = substr($str, $i);
	if score($pre) == score($post) {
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
