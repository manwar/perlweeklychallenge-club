use v5.38;

sub rot_left($s, $n){
    my @l = split '', $s;
    while ($n > 0) {
	$n--;
	my $let = $l[0];
	for my $i (0 .. $#l - 1) {
	    $l[$i] = $l[$i+1];
	}
	$l[$#l] = $let;
    }
    return join '', @l;
}

sub rot_right($s, $n){
    my @l = split '', $s;
    while ($n > 0) {
	$n--;
	my $let = $l[$#l];
	for my $i (reverse (0 .. $#l - 1)) {
	    $l[$i + 1] = $l[$i];
	}
	$l[0] = $let;
    }
    return join '', @l;
}

sub proc($s, @dir) {
    print "Input: \$s = $s\n\t\@directions = ";
    print @$_," " for (@dir);
    print "\n";
    my $out = $s;
    for my $inst (@dir) {
	my ($d, $n) = @$inst;
	$out = ($d == 0) ? rot_left($out, $n)
	    : rot_right($out, $n);
    }
    say "Output: $out";
}

my $str = "hello";
my @directions = ([1,3], [0,3]);
proc($str, @directions);
$str = "abcd";
@directions = ([1, 6]);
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
