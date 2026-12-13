#! /usr/bin/env raku

=begin pod
=TITLE PWC
=head2 Challenge 402 Task 1

Submitted by: Mohammad Sajid Anwar
=head2 Letters Only Hex

You are given a string representing a decimal integer >= 1 without leading zeros.

Write a script that to convert the given string into its uppercase hexadecimal
representation. Replace every digit ‘0’ with the letter ‘O’, also replace every digit ‘1’
with the letter ‘I’. The resulting string should only contain characters: ‘A’, ‘B’, ‘C’,
‘D’, ‘E’, ‘F’, ‘I’, and ‘O’.

=head3 Example 1:

Input: $expr = "16"
Output: "IO"

=head3 Example 2:

Input: $expr = "10"
Output: "A"

=head3 Example 3:

Input: $expr = "2748"
Output: "ABC"

=head3 Example 4:

Input: $expr = "4098"
Output: ""

Hex equivalent: 1002 => IOO2
Mostly valid characters (1, 0, 0), but fails because of a single '2'.

=end pod

multi letters-only-hex(Str:D $expr where / ^ <[1..9]><[0..9]>* $ / --> Str) {
    my $hex-with-subs = $expr.parse-base(10).base(16).trans('0' => 'O', '1' => 'I';);
    return "" if ($hex-with-subs.comb (-) <A B C D E F I O>).elems > 0;
    $hex-with-subs;
}

multi letters-only-hex(Str:D $expr) {
    die "Unexpected input $expr - must be decimal integer >= 1 without leading zeros";
}

#| convert EXPR into letters only hex format
multi MAIN(Str:D $expr) {
    say letters-only-hex($expr);
}

#| run tests
multi MAIN(Bool:D :$test) {
    use Test;

    my @tests;
    @tests.push(%( input => "16", output => "IO"));
    @tests.push(%( input => "10", output => "A"));
    @tests.push(%( input => "2748", output => "ABC"));
    @tests.push(%( input => "4098", output => ""));
    @tests.push(%( input => "1", output => "I"));
    @tests.push(%( input => "2", output => ""));
    @tests.push(%( input => "17", output => "II"));
    @tests.push(%( input => "273", output => "III"));
    @tests.push(%( input => "256", output => "IOO"));

    my @should-throw;
    @should-throw.push(%( input => "" ));
    @should-throw.push(%( input => "0" ));
    @should-throw.push(%( input => "01" ));
    @should-throw.push(%( input => "foo" ));
    @should-throw.push(%( input => "1A" ));

    plan @tests + @should-throw + 3;
    for @tests {
        is letters-only-hex(.<input>), .<output>, "{ .<input> }";
    }
    for @should-throw {
        throws-like { letters-only-hex(.<input>) },
                    Exception,
                    "dies on { .<input> }",
                    message => /Unexpected/;
    }
    my $proc = run($*EXECUTABLE, $?FILE, '1', :out, :err);
    is $proc.out.slurp(:close).trim, 'I', "cli produces result on stdout";
    is $proc.err.slurp(:close), '', "cli produces nothing on stderr";
    is $proc.exitcode, 0, "cli exits cleanly";
}
