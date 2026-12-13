use v6;

sub rot_left($s, $m){
    my @l = $s.comb;
    my $n = $m;
    while $n > 0 {
	$n--;
	my $let = @l[0];
	for 0 .. @l.end - 1 -> $i {
	    @l[$i] = @l[$i+1];
	}
	@l[@l.end] = $let;
    }
    return @l.join('');
}

sub rot_right($s, $m){
    my @l = $s.comb;
    my $n = $m;
    while $n > 0 {
	$n--;
	my $let = @l[@l.end];
	for (0 .. @l.end - 1).reverse -> $i {
	    @l[$i + 1] = @l[$i];
	}
	@l[0] = $let;
    }
    return @l.join('');
}

sub proc($s, @dir) {
    print "Input: \$s = $s\n\t@directions = ";
    print "[" ~ @$_,"] " for @dir;
    print "\n";
    my $out = $s;
    for @dir -> $inst {
	my ($d, $n) = @$inst;
	$out = $d == 0 ?? rot_left($out, $n)
		       !! rot_right($out, $n);
    }
    say "Output: $out";
}

my $str = "hello";
my @directions = ([1,3], [0,3]);
proc($str, @directions);
$str = "abcd";
@directions = ([1, 6],);
proc($str, @directions);
$str = "coding";
@directions = ([0, 4], [1, 2]);
proc($str, @directions);
$str = "planet";
@directions = ([0, 11], [1, 4], [0, 2]);
proc($str, @directions);
$str = "z";
@directions = ([0, 5], [1, 9]);
proc($str, @directions);
