#!/usr/bin/raku

sub display(%files) {
    my @dirs = (%files.values.map({ | @$_ })).unique.sort;
    my $dircount = @dirs.elems;

    for @dirs -> $dir {
        printf '%-15s | ', $dir;
    }
    print "\n";

    for @dirs -> $dir {
        print q{-} x 15, q{ + };
    }
    print "\n";

    for %files.keys.sort -> $file {
        if (%files{$file}.elems < $dircount) {
            for @dirs -> $dir  {
                if $dir ∈ %files{$file} {
                    printf '%-15s', $file;
                } else {
                    print q{ } x 15;
                }
                print q{ | };
            }
            print "\n";
        }
    }
}

sub read(@dirs) {
    my %files;

    for @dirs -> $dir {
        for dir($dir.IO) -> $dirent  {
            my $file = $dirent.basename;
            if $dirent ~~ :d {
                $file ~= '/';
            }

            if %files{$file}:!exists {
                for @dirs -> $d {
                    if "$d/$file".IO ~~ :e {
                        %files{$file}.push($d);
                    }
                }
            }
        }
    }

    return %files;
}

sub MAIN (
    *@directories where @directories.elems > 2 #= directories
) {
    display(read(@directories));
}