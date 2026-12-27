#!/usr/bin/raku

sub canTransform($source, $target) {
    my $sourceLength = $source.chars;
    my $targetLength = $target.chars;

    if ($sourceLength - $targetLength).abs > 1 {
        return False;
    }

    my $op = $sourceLength <=> $targetLength;

    for 0 .. $sourceLength - 1 -> $i {
        my $before = $source.substr(0, $i);

        given $op {
            when Less {
                my $insert = $target.substr($i, 1);
                my $after = $source.substr($i, *);

                if "$before$insert$after" eq $target {
                    return True;
                }
            }
            when Same {
                if $source.substr($i, 1) ne $target.substr($i, 1) {
                    my $replace = $target.substr($i, 1);
                    my $after = $source.substr($i + 1, *);

                    if "$before$replace$after" eq $target {
                        return True;
                    }
                }
            }
            when More {
                my $after = $source.substr($i + 1, *);

                if "$before$after" eq $target {
                    return True;
                }
            }
        }
    }

    return False;
}

sub MAIN(
    Str $source,
    Str $target
) {
    say canTransform($source, $target);
}
