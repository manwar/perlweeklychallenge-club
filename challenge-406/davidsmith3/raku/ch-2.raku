#! /usr/bin/env raku

=begin pod
=TITLE PWC
=head2 Challenge 406 Task 2

Submitted by: Mohammad Sajid Anwar
=head2 Equal Score

You are given a string of lowercase English letters.

The score of a string is the sum of the positions of its characters in the alphabet, where
'a' = 1, 'b' = 2, …, 'z' = 26.

Write a script to find out if there exists an index i such that the given string can be
split into two non-empty substrings str[0..i] and str[(i + 1)..(n - 1)] that have equal
scores. The score of a string is the sum of the positions of its characters in the
alphabets: a=1, b=2 etc.

=head3 Example 1:

Input: $str = "aa"
Output: true

Split at i = 0: Left "a" = 2, Right "a" = 2

=head3 Example 2:

Input: $str = "az"
Output: false

Split at i = 0: Left "a" = 1, Right "z" = 26

=head3 Example 3:

Input: $str = "fcba"
Output: true

Split at i = 0: Left "f" = 6 (length 1), Right "cba" = 3 + 2 + 1 = 6 (length 3)

=head3 Example 4:

Input: $str = "aaaa"
Output: true

Split at i = 1: Left "aa" = 1 + 1 = 2, Right "aa" = 1 + 1 = 2

=head3 Example 5:

Input: $str = "abed"
Output: false

i = 0: Left "a" = 1, Right "bed" = 11
i = 1: Left "ab" = 3, Right "ed" = 9
i = 2: Left "abe" = 8, Right "d" = 4

=end pod

subset Lower of Str where / ^ <[a..z]>* $ /;

constant LETTERS = "_abcdefghijklmnopqrstuvwxyz";

sub binary-search(Int:D $lo, Int:D $hi, @s --> Bool) {
    return False unless $lo < $hi;
    my $i = (($lo + $hi) / 2).ceiling;
    my $left = @s[0..^$i].sum;
    my $right = @s[$i..*].sum;
    return binary-search($lo, $i, @s) if $left > $right;
    return binary-search($i+1, $hi, @s) if $left < $right;
    True
}

multi equal-score(Lower $str --> Bool) {
    my @s = $str.comb.map({ LETTERS.index($_) });
    return binary-search(0, @s.elems - 1, @s);
}

multi equal-score($str) {
    die "Unexpected input $str - must be lowercase English letters"
}

#| determine if STR can be split into substrings with equal scores
multi MAIN(Str:D $str) {
    say equal-score($str);
}

#| run tests
multi MAIN(Bool:D :$test) {
    use Test;

    my @tests;
    @tests.push(%( input => "aa", output => True));
    @tests.push(%( input => "az", output => False));
    @tests.push(%( input => "fcba", output => True));
    @tests.push(%( input => "aaaa", output => True));
    @tests.push(%( input => "abed", output => False));
    @tests.push(%( input => "", output => False));
    @tests.push(%( input => "a", output => False));
    @tests.push(%( input => "z", output => False));
    @tests.push(%( input => "zz", output => True));
    @tests.push(%( input => "a" x 26 ~ "z", output => True));
    @tests.push(%( input => "z" ~ "a" x 26, output => True));

    my @should-throw;
    @should-throw.push(%( input => "A" ));
    @should-throw.push(%( input => "abcD" ));
    @should-throw.push(%( input => "ab3d" ));
    @should-throw.push(%( input => "a%cd" ));

    plan @tests + @should-throw + 3;
    for @tests {
        is equal-score(.<input>), .<output>, "{ .<input>.raku }";
    }
    for @should-throw {
        throws-like { equal-score(.<input>) },
                    Exception,
                    "dies on { .<input>.raku }",
                    message => /Unexpected/;
    }
    my $proc = run($*EXECUTABLE, $?FILE, 'anna', :out, :err);
    is $proc.out.slurp(:close).trim, 'True', "cli produces result on stdout";
    is $proc.err.slurp(:close), '', "cli produces nothing on stderr";
    is $proc.exitcode, 0, "cli exits cleanly";
}
