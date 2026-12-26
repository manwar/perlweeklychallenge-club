#!/usr/bin/perl
use 5.40.1;
use warnings;
use English;

sub getPhrases(@words) {
    my %found;

    my $findPhrases;
    $findPhrases = sub ($remaining, @phrase) {
        if ($remaining == 0) {
            my $fullPhrase = join q{}, @phrase;
            unless (exists $found{$fullPhrase}) {
                $found{$fullPhrase} = true;
            }
            return;
        }

        for my $i (0 .. scalar @words - 3) {
            my $length = $i + 2;
            if ($length > $remaining) {
                next;
            }

            if ($words[$i]) {
                for my $word (@{$words[$i]}) {
                    push @phrase, $word;
                    $findPhrases->($remaining - $length, @phrase);
                    pop @phrase;
                }
            }
        }
    };

    $findPhrases->(8, ());
    return sort keys %found;
}

my @words;

open my $file, '<', '../../data/dictionary.txt' or die "$OS_ERROR\n";
while (my $line = <$file>) {
    chomp $line;
    my $word = lc $line;
    my $length = length $word;
    if (1 < $length < 9 && ($word =~ tr/[olist]/[olist]/) < 3 && $word =~ / ^ [abcdefoilst]* $ /x) {
        $word =~ tr/oilst/01157/;
        push @{$words[$length - 2]}, $word;
    }
}
close $file;

for my $i (0 .. 6) {
    for my $word (@{$words[$i]}) {
        say $word;
    }
}

for my $phrase (getPhrases(@words)) {
    say $phrase;
}