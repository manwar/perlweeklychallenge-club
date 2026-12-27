use v5.38;

sub summ($len) {
    return $len*($len+1)/2;
}

sub proc($str) {
    say "Input: \$str = $str";
    my @chunks;			# contiguous substrings
    my $length = 1;		# length of contiguous chunk
    my @C = split '', $str;
    my $current = $C[0];	# current letter
    for my $i (0 .. $#C - 1) {
	my $next = $C[$i + 1];
	if ($next eq $current) {
	    $length++;
	} else {
	    push @chunks, $current x $length;
	    $length = 1;
	    $current = $next;
	}
    }
    push @chunks, $current x $length;
    my $sum = 0;
    $sum += summ(length($_)) for (@chunks);
    say "Output: $sum";
}

my $str = "zzzz";
proc($str);
$str = "abcd";
proc($str);
$str = "xxyyxx";
proc($str);
$str = "bbbabbb";
proc($str);
$str = "m";
proc($str);

