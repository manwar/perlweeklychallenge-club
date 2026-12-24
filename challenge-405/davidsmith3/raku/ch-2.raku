#! /usr/bin/env raku

=begin pod
=TITLE PWC
=head2 Challenge 405 Task 2

Submitted by: Mohammad Sajid Anwar
=head2 Substring Counter

You are given a string of lowercase English letters.

Write a script to find the total count of contiguous non-empty substrings whose characters
are all identical. Each positional occurrence of a uniform substring is counted separately
by summing over every consecutive run of matching characters.

=head3 Example 1:

Input: $str = "zzzz"
Output: 10

Substrings ("z" × 4, "zz" × 3, "zzz" × 2, "zzzz" × 1) => 10.

=head3 Example 2:

Input: $str = "abcd"
Output: 4

Substrings ("a", "b", "c", "d") have one distinct letter => 4.

=head3 Example 3:

Input: $str = "xxyyxx"
Output: 9

Substrings ("xx", "yy", "xx") have lengths 2, 2, and 2.
Each contributes (2 x 3)/2 = 3 substrings => 3 + 3 + 3 = 9.

=head3 Example 4:

Input: $str = "bbbabbb"
Output: 13

"bbb" (3 -> 6 substrings)
"a" (1 -> 1 substring)
"bbb" (3 -> 6 substrings)
6 + 1 + 6 = 13

=head3 Example 5:

Input: $str = "m"
Output: 1

=end pod

subset Lower of Str where / ^ <[a..z]>* $ /;

multi substring-counter(Lower $str --> Int) {
    my @arr = $str.comb;
    return @arr.elems unless @arr.elems > 1;
    @arr.push("?"); # sentinel to avoid special case where last char not part of run

    # reuse run finder from PWC 399-1
    my $count = 0;
    my $i = 0;
    while $i < (@arr.elems - 1) {
        my $current = 1;
        while (($i + $current) < @arr.elems) && (@arr[$i] eq @arr[$i + $current]) {
            $current++;
        }
        #   a a b ?
        #   ^   ^   count += 3
        #   a a b ?
        #       ^ ^ count += 1
        $count += (1..$current).sum; # "a" = 1, "aa" = 3, "aaa" = 6, "aaaa" = 10...
        $i += $current;
    }
    $count;
}

multi substring-counter($str) {
    die "Unexpected input $str - must be only lowercase English letters";
}

#| Find count of contiguous non-empty substrings with identical characters
multi MAIN(Str:D $str) {
    say substring-counter($str);
}

#| run tests
multi MAIN(Bool:D :$test) {
    use Test;

    my @tests;
    @tests.push(%( input => "zzzz", output => 10));
    @tests.push(%( input => "abcd", output => 4));
    @tests.push(%( input => "xxyyxx", output => 9));
    @tests.push(%( input => "bbbabbb", output => 13));
    @tests.push(%( input => "m", output => 1));
    @tests.push(%( input => "", output => 0));
    @tests.push(%( input => "aa", output => 3));
    @tests.push(%( input => "ab", output => 2));
    @tests.push(%( input => "ba", output => 2));
    @tests.push(%( input => "aaa", output => 6));
    @tests.push(%( input => "aab", output => 4));
    @tests.push(%( input => "aba", output => 3));
    @tests.push(%( input => "baa", output => 4));

    my @should-throw;
    @should-throw.push(%( input => "?" ));
    @should-throw.push(%( input => "A" ));
    @should-throw.push(%( input => "foO" ));

    plan @tests + @should-throw + 3;
    for @tests {
        is substring-counter(.<input>), .<output>, "{ .<input>.raku }";
    }
    for @should-throw {
        throws-like { substring-counter(.<input>) },
                    Exception,
                    "dies on { .<input>.raku }",
                    message => /Unexpected/;
    }
    my $proc = run($*EXECUTABLE, $?FILE, 'foo', :out, :err);
    is $proc.out.slurp(:close).trim, '4', "cli produces result on stdout";
    is $proc.err.slurp(:close), '', "cli produces nothing on stderr";
    is $proc.exitcode, 0, "cli exits cleanly";
}
