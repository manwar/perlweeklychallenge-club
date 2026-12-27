#!/usr/bin/env perl
#

use v5.36;
use Test::More;

use String::Diff;

my @examples = (
    { in => ["ab",   "acb" ], out => "true"  },
    { in => ["1203", "1213"], out => "true"  },
    { in => ["a",    ""    ], out => "true"  },
    { in => ["cab",  "ad"  ], out => "false" },
    { in => ["abc",  "abc" ], out => "false" },
);

sub one_edit($s, $t) {
    return 'false' if
       abs(length($s) - length($t)) > 1 or
       $s eq $t;
    
    my $diff = String::Diff::diff_fully($s, $t);

=comment

    print "$s:$t\n";
    say 'diff0';
    for my $line (@{ $diff->[0] }) {
        print "$line->[0]: '$line->[1]'\n";
    }
    say 'diff1';
    for my $line (@{ $diff->[1] }) {
        print "$line->[0]: '$line->[1]'\n";
    }

=cut

    for my $diff_side (0, 1) {
        my $diff_size = 0;
        foreach my $delta (
	    @{ $diff->[ $diff_side ] }
        ) {
           next unless $delta->[ 0 ] =~ /^[+-]/;
            my ($delta_chars) =
                $delta =~ /^[+-]: '(.*)'/;
            $diff_size += length($delta->[ 1 ]);
       }
       return 'false' if $diff_size > 1;
    }

    return 'true';
}

foreach my $e (@examples) {
    ok one_edit(@{$e->{in}}) eq $e->{out};
}
done_testing;
