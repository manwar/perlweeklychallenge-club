#! /usr/bin/env raku

=begin pod
=TITLE PWC
=head2 Challenge 406 Task 1

Submitted by: Mohammad Sajid Anwar
=head2 Abbreviation Magic

You are given a string of lowercase English letters.

Write a script to create abbreviation of the given string using the expression: first_char
+ str(length - 2) + last_char when the string size is > 2 otherwise keep it as is.

=head3 Example 1:

Input: $str = "dig"
Output: "d1g"

=head3 Example 2:

Input: $str = "internationalization"
Output: "i18n"

=head3 Example 3:

Input: $str = "weekly"
Output: "w4y"

=head3 Example 4:

Input: $str = "perl"
Output: "p2l"

=head3 Example 5:

Input: $str = "challenge"
Output: "c7e"

=end pod

subset Lower of Str where / ^ <[a..z]>* $ /;

multi abbreviation-magic(Lower $str --> Str) {
    return $str unless $str.chars > 2;
    $str.substr(0, 1) ~ $str.chars - 2 ~ $str.substr(*-1, 1);
}

multi abbreviation-magic($str) {
    die "Unexpected input $str - must be lowercase English letters"
}

#| abbreviate STR by replacing the middle characters with their count
multi MAIN(Str:D $str) {
    say abbreviation-magic($str);
}

#| run tests
multi MAIN(Bool:D :$test) {
    use Test;

    my @tests;
    @tests.push(%( input => "dig", output => "d1g"));
    @tests.push(%( input => "internationalization", output => "i18n"));
    @tests.push(%( input => "weekly", output => "w4y"));
    @tests.push(%( input => "perl", output => "p2l"));
    @tests.push(%( input => "challenge", output => "c7e"));
    @tests.push(%( input => "", output => ""));
    @tests.push(%( input => "a", output => "a"));
    @tests.push(%( input => "aa", output => "aa"));
    @tests.push(%( input => "aaa", output => "a1a"));
    @tests.push(%( input => "aaaa", output => "a2a"));

    my @should-throw;
    @should-throw.push(%( input => "A" ));
    @should-throw.push(%( input => "abcD" ));
    @should-throw.push(%( input => "ab3d" ));
    @should-throw.push(%( input => "a%cd" ));

    plan @tests + @should-throw + 3;
    for @tests {
        is abbreviation-magic(.<input>), .<output>, "{ .<input>.raku }";
    }
    for @should-throw {
        throws-like { abbreviation-magic(.<input>) },
                    Exception,
                    "dies on { .<input>.raku }",
                    message => /Unexpected/;
    }
    my $proc = run($*EXECUTABLE, $?FILE, 'raku', :out, :err);
    is $proc.out.slurp(:close).trim, 'r2u', "cli produces result on stdout";
    is $proc.err.slurp(:close), '', "cli produces nothing on stderr";
    is $proc.exitcode, 0, "cli exits cleanly";
}
