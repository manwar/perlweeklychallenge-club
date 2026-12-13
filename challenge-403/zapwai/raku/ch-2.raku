use v6;

sub is_bal($num) {
    my @d = $num.comb;
    my $odd_sum = 0;
    my $even_sum = 0;
    for 0 .. @d.end -> $i {
	if $i % 2 == 0 {
	    $even_sum += @d[$i];
	} else {
	    $odd_sum += @d[$i];
	}
    }
    return $odd_sum == $even_sum;
}

sub proc($num) {
    say "Input: \$num = $num";
    say "Output: ", is_bal($num) ?? "true" !! "false";
}

my $num = "11";
proc($num);
$num = "4202";
proc($num);
$num = "25";
proc($num);
$num = "937186";
proc($num);
$num = "998877";
proc($num);
