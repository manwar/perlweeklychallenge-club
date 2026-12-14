use v5.38;

sub proc($s) {
    say "Input: \$str = $s";
    my @d = split '', $s;
    my @o = grep {$_ !~ /[aeiou]/} @d;
    my $o = join '', @o;
    say "Output: $o";
}

my $str = "algorithm";
proc($str);

