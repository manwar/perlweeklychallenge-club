#!/usr/bin/perl
use 5.40.1;
use warnings;
use English;

my ($filename, $dictionary) = @ARGV;

my @grid;
open my $file1, '<', $filename or die "OS_ERROR\n";
while (my $line = <$file1>) {
    push @grid, [ split /\s+/, lc $line];
}
close $file1;

my %words;
open my $file2, '<', $dictionary or die "$OS_ERROR\n";
while (my $line = <$file2>) {
    chomp $line;
    if (length $line > 4) {
        $words{lc $line} = true;
    }
}
close $file2;

my %foundWords;

for my $rowIndex (0 .. scalar @grid - 1) {
    for my $columnIndex (0 .. scalar @{$grid[$rowIndex]}) {
        for my $rowStep (-1, 0, 1) {
            for my $columnStep (-1, 0, 1) {
                if ($rowStep == 0 && $columnStep == 0) {
                    next;
                }

                my $searchRow = $rowIndex;
                my $searchColumn = $columnIndex;
                my $candidate = q{};

                while ($searchRow >= 0
                    && $searchRow < scalar @grid
                    && $searchColumn >= 0
                    && $searchColumn < scalar @{$grid[$searchRow]}) {
                    $candidate .= @{$grid[$searchRow]}[$searchColumn];

                    if (exists $words{$candidate}) {
                        $foundWords{$candidate} = true;
                    }

                    $searchRow += $rowStep;
                    $searchColumn += $columnStep;
                }
            }
        }
    }
}

for my $word (sort keys %foundWords) {
    say $word;
}
