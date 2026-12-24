#! /usr/bin/env raku

=begin pod
=TITLE PWC
=head2 Challenge 405 Task 1

Submitted by: Mohammad Sajid Anwar
=head2 Single Character Delta

You are given two strings, $source and $target.

Write a script if you can transform $source into $target using exactly one of the
following operations.

Insert: add one character into $source to form $target
Delete: Remove one character from $source to form $target
Replace: Change one character in $source to a different character to form $target

=head3 Example 1:

Input: $source = "ab"
       $target = "acb"
Output: true

Insert 'c' in 'ab'.

=head3 Example 2:

Input: $source = "1203"
       $target = "1213"
Output: true

Replace '0' with '1' in '1203'.

=head3 Example 3:

Input: $source = "a"
       $target = ""
Output: true

Delete 'a' from 'a'.

=head3 Example 4:

Input: $source = "cab"
       $target = "ad"
Output: false

Requires more than one edit.

=head3 Example 5:

Input: $source = "abc"
       $target = "abc"
Output: false

Zero edits needed.

=end pod

sub single-character-delta(Str:D $source, Str:D $target --> Bool) {
    # eliminate Delete operation by making shorter string the source
    my ($s, $t) = ($source, $target).sort({ .chars });

    # stop immediately when hopeless
    return False unless $t.chars == $s.chars || $t.chars == $s.chars + 1;

    # test for Replace
    if $t.chars == $s.chars {
        return different-chars-count($s, $t) == 1;
    }

    # test for Insert
    for ^$t.chars -> $i {
        return True if different-chars-count($s, remove-at($t, $i)) == 0
    }
    False;
}

sub different-chars-count(Str:D $s, Str:D $t where { .chars == $s.chars } --> Int) {
    ($s.comb Zne $t.comb).grep({ .Bool }).elems;
}

sub remove-at(Str $s, Int:D $index-to-remove --> Str:D) {
    $s.comb.pairs.grep({ .key != $index-to-remove }).map({ .value }).join;
}

#| determine if SOURCE can be converted into TARGET using one operation
multi MAIN(Str:D $source, Str:D $target) {
    say single-character-delta($source, $target);
}

#| run tests
multi MAIN(Bool:D :$test) {
    use Test;

    my @tests;
    @tests.push(%( input => ("ab", "acb"), output => True));
    @tests.push(%( input => ("1203", "1213"), output => True));
    @tests.push(%( input => ("a", ""), output => True));
    @tests.push(%( input => ("cab", "ad"), output => False));
    @tests.push(%( input => ("abc", "abc"), output => False));
    @tests.push(%( input => ("", ""), output => False));
    @tests.push(%( input => ("1", "1"), output => False));
    @tests.push(%( input => ("12", "12"), output => False));
    @tests.push(%( input => ("abcd", "a"), output => False));
    @tests.push(%( input => ("a", "abcd"), output => False));
    @tests.push(%( input => ("1", "12"), output => True));
    @tests.push(%( input => ("1", "21"), output => True));
    @tests.push(%( input => ("12", "1"), output => True));
    @tests.push(%( input => ("21", "1"), output => True));
    @tests.push(%( input => ("sjfkldsajf;sdkf;", "sjfkldsajfsdkf;"), output => True));
    @tests.push(%( input => ("sjfkldsajf;sdkf;", "sjfkld?ajfsdkf;"), output => False));

    plan @tests + 3;
    for @tests {
        is single-character-delta(|.<input>), .<output>, "{ .<input>.raku }";
    }
    my $proc = run($*EXECUTABLE, $?FILE, 'foo', 'bar', :out, :err);
    is $proc.out.slurp(:close).trim, 'False', "cli produces result on stdout";
    is $proc.err.slurp(:close), '', "cli produces nothing on stderr";
    is $proc.exitcode, 0, "cli exits cleanly";
}
