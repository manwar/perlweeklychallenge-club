#!/usr/bin/env perl

# The Weekly Challenge 404, task 2: Total Distance
# Pass words on the command line, or run without arguments for the tests.
use v5.16;
use warnings;

my %at;
@at{split //, 'qwertyuiopasdfghjklzxcvbnm'} = 0 .. 25;

sub distance {
    my ($word) = @_;
    my ($here, $total) = (0, 0);
    # Before each step, $here is the last key typed, or q at the start.
    for my $letter (split //, $word) {
        my $next = $at{$letter};
        $total += abs($next - $here);
        $here = $next;
    }
    return $total;
}

if (@ARGV) {
    say distance($_) for @ARGV;
    exit;
}

require Test::More;
my %examples = (
    top => 9, reed => 14, zap => 29, qqq => 0, wer => 3,
    '' => 0, m => 25, qmqm => 75, abba => 36,
);
for my $word (sort keys %examples) {
    Test::More::is(distance($word), $examples{$word}, "type '$word'");
}
Test::More::done_testing();
