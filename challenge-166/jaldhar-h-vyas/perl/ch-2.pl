#!/usr/bin/perl
use 5.40.1;
use warnings;
use English;

sub display($dirs, $files) {
    my @dirs = sort @{$dirs};
    my $dircount = scalar @dirs;

    for my $dir (@dirs) {
        printf '%-15s | ', $dir;
    }
    print "\n";

    for my $dir (@dirs) {
        print q{-} x 15, q{ + };
    }
    print "\n";

    for my $file (sort keys %{$files}) {
        if (scalar @{$files->{$file}} < $dircount) {
            for my $dir (@dirs) {
                if (grep { $_ eq $dir } @{$files->{$file}}) {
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

sub readDirectories(@dirs) {
    my $files = {};

    for my $dir (@dirs) {
        opendir(my $dh,  $dir) || die "$dir: $OS_ERROR\n";
        while (my $dirent = readdir $dh) {
            if ($dirent =~ /^\.{1,2}$/) {
                next;
            }

            if (-d "$dir/$dirent") {
                $dirent .= '/';
            }

            if (!exists $files->{$dirent}) {
                for my $d (@dirs) {
                    if (-e "$d/$dirent") {
                        push @{$files->{$dirent}}, $d;
                    }
                }
            }
        }
        closedir $dh;
    }

    return $files;
}

my @directories = @ARGV;

if (scalar @directories > 2) {
    display(\@directories, readDirectories(@directories));
} else {
    say 'Need at least three directories.';
}
