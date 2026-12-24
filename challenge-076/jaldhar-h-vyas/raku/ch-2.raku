#!/usr/bin/raku

sub MAIN(
    Str $filename,
    Str $dictionary,
) {
    my @grid = $filename.IO.lines.map({ .lc.words.Array });

    my %words =
        ($dictionary.IO.lines».chomp).grep({ $_.chars > 4 }).map({ .lc => True });
    my %foundWords;

    for 0 .. @grid.end -> $rowIndex {
        for 0 .. @grid[$rowIndex].end -> $columnIndex {
            for -1, 0, 1 -> $rowStep {
                for -1, 0, 1 -> $columnStep {
                    if $rowStep == 0 && $columnStep == 0 {
                        next;
                    }

                    my $searchRow = $rowIndex;
                    my $searchColumn = $columnIndex;
                    my $candidate = '';

                    while $searchRow >= 0
                        && $searchRow < @grid.elems
                        && $searchColumn >= 0
                        && $searchColumn < @grid[$searchRow].elems {
                        $candidate ~= @grid[$searchRow][$searchColumn];

                        if %words{$candidate}:exists {
                            %foundWords{$candidate} = True
                        }
 
                        $searchRow += $rowStep;
                        $searchColumn += $columnStep;
                    }
                }
            }
        }
    }

    %foundWords.keys.sort».say;
}