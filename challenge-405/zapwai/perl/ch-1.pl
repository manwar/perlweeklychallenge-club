use v5.38;
my $TRIALS = 1_000_000;

sub same_length_change($s,$t) {
    my @S = split '', $s;
    my @T = split '', $t;
    my $cnt = 0;
    for my $i (0 .. $#S) {
	$cnt++ if ($S[$i] ne $T[$i]);
    }
    return ($cnt < 2) ? "true" : "false";
}

sub del($s, $t) {
    my @S = split '', $s;
    my @T = split '', $t;
    for (1 .. $TRIALS) {
	my @s = @S;
	my $pos = int ($#S+1)*rand();
	splice @s, $pos, 1;
	my $news = join '', @s;
	return "true" if ($news eq $t);
    }
    return "false";
}

sub add($s, $t) {
    my @S = split '', $s;
    my @T = split '', $t;
    my $alph = "abcdefghijklmnopqrstuvwxyz0123456789";
    for (1 .. 3*$TRIALS) {
	my @s = @S;
	my $pos = int ($#S+1)*rand();
	my $r = int 36*rand();
	my $char = substr $alph, $r, 1;
	splice @s, $pos, 0, $char;
	my $news = join '', @s;
	return "true" if ($news eq $t);
    }
    return "false";
}

sub proc($source, $target) {
    say "Input: \$source = $source, \$target = $target";
    my $o;
    my $slen = length($source);
    my $tlen = length($target);
    $o = "false" if ($source eq $target);
    unless ($o) {
	if ($slen == $tlen) {
	    $o = same_length_change($source, $target);
	} elsif ($slen < $tlen) {
	    $o = add($source, $target);
	} else {
	    $o = del($source, $target);
	}
    }
    say "Output: $o";
}

my $source = "ab";
my $target = "acb";
proc($source, $target);
$source = "1203";
$target = "1213";
proc($source, $target);
$source = "a";
$target = "";
proc($source, $target);
$source = "cab";
$target = "ad";
proc($source, $target);
$source = "abc";
$target = "abc";
proc($source, $target);
