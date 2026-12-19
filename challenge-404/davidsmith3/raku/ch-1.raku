#! /usr/bin/env raku

=begin pod
=TITLE PWC
=head2 Challenge 404 Task 1

Submitted by: Mohammad Sajid Anwar
=head2 Vowel Extractor

You are given a string of lowercase English letters.

Write a script to filter out every vowel (a, e, i, o, u) while preserving the relative
order of all remaining characters and return the resulting string, or an empty string if
no non-vowel characters remain.


=head3 Example 1:

Input: $str = "algorithm"
Output: "lgrthm"

The vowels 'a' and 'o' are removed, leaving 'l', 'g', 'r', 't', 'h', 'm' in order.

=head3 Example 2:

Input: $str = "uoiea"
Output: ""

Every character in the input is one of the five vowels, so all characters are dropped.

=head3 Example 3:

Input: $str = "rhythms"
Output: "rhythms"

=head3 Example 4:

Input: $str = "baaabaa"
Output: "bb"

=head3 Example 5:

Input: $str = "z"
Output: "z"

=end pod

subset LowercaseLetters of Str where / ^ <[a..z]>* $ /;

multi vowel-extractor(LowercaseLetters $str --> Str) {
    $str.comb(/ <-[aeiou]> /).join;
}

multi vowel-extractor($str) {
    die "Unexpected input $str - must consist only of lowercase English letters";
}

#| remove vowels from STR while preserving the relative order of the remaining characters
multi MAIN(Str:D $str) {
    say vowel-extractor($str);
}

#| run tests
multi MAIN(Bool:D :$test) {
    use Test;

    my @tests;
    @tests.push(%( input => "algorithm", output => "lgrthm"));
    @tests.push(%( input => "uoiea", output => ""));
    @tests.push(%( input => "rhythms", output => "rhythms"));
    @tests.push(%( input => "baaabaa", output => "bb"));
    @tests.push(%( input => "z", output => "z"));
    @tests.push(%( input => "", output => ""));

    my @should-throw;
    @should-throw.push(%( input => "A" ));
    @should-throw.push(%( input => "foo!" ));
    @should-throw.push(%( input => "bar4" ));

    plan @tests + @should-throw + 3;
    for @tests {
        is vowel-extractor(.<input>), .<output>, "{ .<input> }";
    }
    for @should-throw {
        throws-like { vowel-extractor(.<input>) },
                    Exception,
                    "dies on { .<input> }",
                    message => /Unexpected/;
    }
    my $proc = run($*EXECUTABLE, $?FILE, 'foo', :out, :err);
    is $proc.out.slurp(:close).trim, 'f', "cli produces result on stdout";
    is $proc.err.slurp(:close), '', "cli produces nothing on stderr";
    is $proc.exitcode, 0, "cli exits cleanly";
}
