use v6;

my @engl = << zero one two three four five six seven eight nine >>;

sub engl_word(@d){
    my $s;
    $s ~= @engl[$_] for @d;
    return $s;
}

sub odd_count($w) {
    my @l = $w.comb;
    my %f;
    %f{$_}++ for @l;
    my $cnt = 0;
    for keys %f -> $k {
	$cnt++ if %f{$k} % 2 == 1;
    }
    return $cnt;
}

sub proc($int) {
    say "Input: \$int = $int";
    my @d = $int.comb;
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
