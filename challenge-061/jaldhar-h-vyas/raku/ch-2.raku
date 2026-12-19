#!/usr/bin/raku

sub MAIN(
    $str where { $str.chars ~~ 4 .. 12 && $str ~~ /^\d+$/ } #= a string of 4 to 12 digits
) {
    for 1..3 -> $firstLength {
        for 1..3 -> $secondLength {
            for 1..3 -> $thirdLength {
                my $fourthLength = $str.chars - 
                    ($firstLength, $secondLength, $thirdLength).sum;
                unless $fourthLength ~~ 1..3 {
                    next;
                }

                my @octets = (
                    $str.substr(0, $firstLength),
                    $str.substr($firstLength, $secondLength),
                    $str.substr($firstLength + $secondLength, $thirdLength),
                    $str.substr($firstLength + $secondLength + $thirdLength, $fourthLength)
                );

                my $validAddress = True;
                for @octets -> $octet {
                    if ($octet.chars > 1 && $octet.starts-with('0')) ||
                    $octet.Int > 255 {
                        $validAddress = False;
                        last;
                    }
                }

                if $validAddress {
                    @octets.join('.').say;
                }
            }
        }
    }
}
