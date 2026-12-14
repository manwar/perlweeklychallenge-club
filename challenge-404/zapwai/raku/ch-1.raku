use v6;

sub proc($s) {
    say "Input: \$str = $s";
    my $o = $s.comb.grep({$_ !~~ /<[aeiou]>/}).join('');
    say "Output: $o";
}

my $str = "algorithm";
proc($str);

