use v5.38;

my @engl = qw( zero one two three four five six seven eight nine );

sub engl_word(@d){
    my $s;
    foreach my $num (@d) {
	$s .= $engl[$num];
    }
    return $s;
}

sub odd_count($w) {
    my @l = split '', $w;
    my %f;
    $f{$_}++ for (@l);
    my $cnt = 0;
    for my $k (keys %f) {
	$cnt++ if ($f{$k} % 2 == 1);
    }
    return $cnt;
}

sub proc($int) {
    say "Input: \$int = $int";
    my @d = split '', $int;
    my $s = engl_word(@d);
    say "Output: ", odd_count($s);
}

my $int = 5;
proc($int);
$int = 33;
proc($int);
$int = 12;
proc($int);
$int = 204;
proc($int);
$int = 123;
proc($int);
