#!/usr/bin/raku

sub getPhrases(@words) {
    my %found;

    sub findPhrases($remaining, @phrase) {
        if $remaining == 0 {
            my $fullPhrase = @phrase.join(q{});
            unless %found{$fullPhrase}:exists {
                %found{$fullPhrase} = True;
            }
            return;
        }

        for 0 .. @words.end - 2 -> $i {
            my $length = $i + 2;
            if $length > $remaining {
                next;
            }

            if @words[$i] {
                for @words[$i;*] -> $word {
                    @phrase.push($word);
                    findPhrases($remaining - $length, @phrase);
                    @phrase.pop;
                }
            }
        }
    }

    findPhrases(8, []);
    return %found.keys.sort;
}

sub MAIN () {
    my @words[7];

    for '../../data/dictionary.txt'.IO.lines -> $line {
        my $word = $line.lc.chomp;
        if $word.chars ~~ 2..8 && $word.match(/ (<[oilst]>) /, :g).elems < 3 &&
        $word.match(/ ^ <[abcdefoilst]>* $ /) {
            @words[$word.chars - 2].push($word.trans('oilst' => '01157'));
        }
    }

    for 0 .. @words.end -> $i {
        for @words[$i;*] -> $word {
            say $word;
        }
    }

    getPhrases(@words)».say;
}
